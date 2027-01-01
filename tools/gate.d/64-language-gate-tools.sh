set -eu
mkdir -p target/language-gate-tools/bin
for name in bash dirname readlink; do
    ln -sf "$(command -v "$name")" "target/language-gate-tools/bin/$name"
done
PATH="$PWD/target/language-gate-tools/bin"
export PATH
for entry in 'kotlin kotlinc' 'php php' 'swift swift' 'vb dotnet'; do
    script=${entry%% *}
    tool=${entry#* }
    if output=$(bash "$script/gate.sh" 2>&1); then
        status=0
    else
        status=$?
    fi
    missing_line="MISSING TOOL: $tool"
    if [ "$status" -ne 1 ] || ! printf '%s\n' "$output" | grep -F -x "$missing_line" >/dev/null; then
        printf 'language gate tool check failed for %s (status %s):\n%s\n' "$script" "$status" "$output" >&2
        exit 1
    fi
done
for script in kotlin/gate.sh php/gate.sh swift/gate.sh vb/gate.sh; do
    if grep -E 'S[K]IPPED' "$script" >/dev/null; then
        printf 'language gate still contains a skipped check: %s\n' "$script" >&2
        exit 1
    fi
done
echo 'language gate missing-tool checks passed'
