import com.ricemath.blackhole.kotlin.BlackholeException
import com.ricemath.blackhole.kotlin.Measured
import com.ricemath.blackhole.kotlin.Settings
import com.ricemath.blackhole.kotlin.kerr_isco_radius_rg
import com.ricemath.blackhole.kotlin.kerr_isco_radius_rg_u
import java.io.File
import java.lang.reflect.InvocationTargetException
import java.lang.reflect.Method
import kotlin.math.abs
import kotlin.math.max

/** The test programs of the Kotlin package. The first argument is the test name; a failed check throws. */

private val root = File(System.getProperty("repo.root", "."))

private fun require(ok: Boolean, message: () -> String) {
    if (!ok) throw AssertionError(message())
}

/** The functions of the Kotlin wrapper, found by reflection on the generated file class. */
private fun wrappers(): List<Method> =
    Class.forName("com.ricemath.blackhole.kotlin.BlackholeKt").declaredMethods
        .filter { java.lang.reflect.Modifier.isPublic(it.modifiers) && !it.isSynthetic && !it.name.contains('$') }

/** A plain function: an optional mode key, doubles, and the optional Settings at the end. */
private fun isPlain(m: Method): Boolean {
    if (m.name.endsWith("_u") || m.name.endsWith("_propagate")) return false
    var types = m.parameterTypes.toList()
    if (types.isNotEmpty() && types.last() == Settings::class.java) types = types.dropLast(1)
    if (types.isNotEmpty() && types.first() == String::class.java) types = types.drop(1)
    return types.all { it == Double::class.javaPrimitiveType }
}

private fun hasMode(m: Method) = m.parameterTypes.isNotEmpty() && m.parameterTypes[0] == String::class.java

private fun hasSettings(m: Method) = m.parameterTypes.isNotEmpty() && m.parameterTypes.last() == Settings::class.java

private fun call(m: Method, mode: String?, args: DoubleArray): Any? {
    val list = ArrayList<Any?>()
    if (hasMode(m)) list.add(mode)
    args.forEach { list.add(it) }
    if (hasSettings(m)) list.add(null)
    try {
        return m.invoke(null, *list.toTypedArray())
    } catch (e: InvocationTargetException) {
        throw e.cause ?: e
    }
}

private fun inputCount(m: Method) = m.parameterCount - (if (hasMode(m)) 1 else 0) - (if (hasSettings(m)) 1 else 0)

private fun headerNames(
    text: String = File(root, "capi/include/ricemath_blackhole.h").readText()
): List<String> {
    val names = Regex("^int32_t rm_blackhole_(\\w+)\\(", RegexOption.MULTILINE).findAll(text)
        .map { it.groupValues[1] }.distinct().toList()
    require(names.isNotEmpty()) { "no function found in the header" }
    // The C number forms come with the own task of this language.
    return names.filter { n ->
        listOf("_f32", "_ratio", "_i64").none { n.endsWith(it) && n.removeSuffix(it) in names }
    }.map { it.removeSuffix("_with") }.distinct()
}

private fun missing(source: String, reasons: Set<String>): List<String> =
    headerNames().filter { name ->
        !Regex("^fun " + Regex.escape(name) + "\\(", RegexOption.MULTILINE).containsMatchIn(source) &&
            name !in reasons
    }

private fun coverage() {
    // Both plain and settings forms are deferred only when their C companion exists.
    val sample = listOf(
        "example", "example_with", "example_f32", "example_ratio", "example_i64",
        "example_with_f32", "example_with_ratio", "example_with_i64",
        "settings_only_with", "settings_only_with_f32", "settings_only_with_ratio", "settings_only_with_i64",
        "orphan_f32", "orphan_ratio", "orphan_i64"
    ).joinToString("\n") { "int32_t rm_blackhole_$it();" }
    require(headerNames(sample) == listOf("example", "settings_only", "orphan_f32", "orphan_ratio", "orphan_i64")) {
        "C number forms must match raw companion names before normalizing settings variants"
    }
    val source = File(root, "kotlin/src/main/kotlin/com/ricemath/blackhole/kotlin/Blackhole.kt").readText()
    val lines = File(root, "kotlin/not-in-this-package.tsv").readLines().filter { it.isNotBlank() }
    val reasons = lines.map {
        val cells = it.split('\t')
        require(cells.size == 2 && cells[1].isNotBlank()) { "no reason in the line: $it" }
        cells[0]
    }.toSet()
    val gone = missing(source, reasons)
    require(gone.isEmpty()) { "the Kotlin package misses: $gone" }
    val victim = "kerr_isco_radius_rg_propagate"
    val now = missing(source.replace("fun $victim(", "fun other_$victim("), reasons)
    require(now == listOf(victim)) { "the copy without $victim reports $now" }
    println("coverage: passed (${headerNames().size} names, ${reasons.size} with a reason)")
}

private fun replay() {
    val plain = wrappers().filter { isPlain(it) }
    val byShort = plain.associateBy { it.name.substring(it.name.indexOf('_') + 1) }
    val seen = HashSet<String>()
    var count = 0
    File(root, "tests/data").listFiles { f -> f.name.endsWith(".tsv") && f.name != "plain_api.tsv" }!!.sortedBy { it.name }.forEach { file ->
        file.readLines().forEach { line ->
            val cells = line.split('\t')
            if (cells[0] == "function" || cells[0].startsWith("check_")) return@forEach
            val key = cells[0]
            val mode = if (':' in key) key.substringAfter(':') else null
            val m = byShort[if (mode == null) key else key.substringBefore(':')] ?: return@forEach
            val n = inputCount(m)
            if (cells.size <= n + 1 || cells[n + 1].isEmpty()) return@forEach
            val input = DoubleArray(n) { cells[it + 1].toDouble() }
            val got = call(m, mode, input) as Double
            val reference = cells[n + 1].toDouble()
            if (reference.isFinite()) {
                require(abs(got - reference) <= 1e-6 * max(abs(reference), 1.0)) {
                    "$key ${input.toList()}: got $got, reference $reference"
                }
            }
            seen.add(m.name)
            count++
        }
    }
    require(count > 500) { "too few reference rows replayed: $count" }
    plain.filter { it.name !in seen }.forEach {
        println("no replay data: ${it.name} (the files tests/data have no row for it)")
    }
    println("no float replay: the reference data and the Java package have double values only")
    println("replay: passed ($count checks)")
}

private fun errors() {
    var count = 0
    for (m in wrappers().filter { isPlain(it) }) {
        val n = inputCount(m)
        for (bad in 0 until n) {
            val input = DoubleArray(n) { 1.0 }
            input[bad] = Double.NaN
            try {
                call(m, "berti06_l2_m2_n0", input)
                require(false) { "${m.name} accepted NaN" }
            } catch (e: BlackholeException) {
                require(e.kind() == "NotFinite" || e.kind() == "OutOfRange") { "${m.name}: kind ${e.kind()}" }
                require(e.argument().isNotEmpty() && e.reason().isNotEmpty()) { "${m.name}: no argument or reason" }
            }
            count++
        }
    }
    val e = try {
        kerr_isco_radius_rg(spin = 2.0)
        null
    } catch (caught: BlackholeException) {
        caught
    }
    require(e != null && e.kind() == "OutOfRange" && e.argument() == "spin") { "spin 2: $e" }
    require(kerr_isco_radius_rg(spin = 0.0) == 6.0) { "the process goes on after an error" }
    val bad = try {
        kerr_isco_radius_rg_u(spin = Measured(0.5, -1.0))
        null
    } catch (caught: BlackholeException) {
        caught
    }
    require(bad != null) { "a negative standard deviation was accepted" }
    val u = kerr_isco_radius_rg_u(spin = Measured(0.5, 0.01))
    require(u.value == kerr_isco_radius_rg(spin = 0.5) && u.stdDev > 0.0) { "uncertain result: $u" }
    require(Settings.defaults() != null) { "default settings" }
    println("errors: passed (${count + 4} checks)")
}

private fun block(page: String, fence: String): String {
    val m = Regex("```$fence\n(.*?)```", RegexOption.DOT_MATCHES_ALL).find(page)
    require(m != null) { "the page has no $fence block" }
    return m!!.groupValues[1]
}

/** The gate compiles and runs the example of the page into target/kotlin/page; this test compares. */
private fun page() {
    val text = File(root, "kotlin/README.md").readText()
    require(text.startsWith("<!-- user-page -->")) { "the mark of the page" }
    require(!text.contains("<!-- package: in preparation -->")) { "the page is in preparation" }
    val dir = File(root, "target/kotlin/page")
    val source = File(dir, "Example.kt").readText()
    require(source == block(text, "kotlin")) { "the example that ran is not the example of the page" }
    val got = File(dir, "output.txt").readText()
    require(got == block(text, "text")) { "the output differs from the page:\n$got" }
    println("page example: passed (1 check)")
}

fun main(args: Array<String>) {
    when (args.firstOrNull()) {
        "coverage" -> coverage()
        "replay" -> replay()
        "errors" -> errors()
        "page" -> page()
        else -> throw IllegalArgumentException("test name: coverage, replay, errors or page")
    }
}
