import CRiceMathBlackhole

/// The description of one setting.
public struct SettingInfo: Sendable, Equatable {
    /// The key.
    public let key: String
    /// The unit, `-` for none.
    public let unit: String
    /// The citation.
    public let citation: String
    /// The locator in the citation.
    public let locator: String
    /// The description.
    public let text: String
    /// True when the default is an exact number.
    public let exact: Bool
}

/// The settings (constants of the papers) that some functions use.
public final class Settings: @unchecked Sendable {
    private let storage: UnsafeMutableRawPointer

    var pointer: OpaquePointer { OpaquePointer(storage) }

    /// Make the settings with the defaults of the library.
    public init() throws {
        var size = 0
        var align = 0
        var detail = rm_blackhole_detail()
        try Support.check(rm_blackhole_settings_size(&size), detail)
        try Support.check(rm_blackhole_settings_align(&align), detail)
        storage = UnsafeMutableRawPointer.allocate(byteCount: size, alignment: align)
        let status = rm_blackhole_settings_default(OpaquePointer(storage), &detail)
        if status != 0 {
            storage.deallocate()
        }
        try Support.check(status, detail)
    }

    deinit {
        storage.deallocate()
    }

    /// Make the settings with the defaults of the library.
    public static func defaults() throws -> Settings { try Settings() }

    /// Read one setting.
    public func get(_ key: String) throws -> Measured {
        var out = rm_blackhole_measured()
        var detail = rm_blackhole_detail()
        let bytes = Array(key.utf8)
        let status = bytes.withUnsafeBufferPointer {
            rm_blackhole_settings_get(pointer, $0.baseAddress, $0.count, &out, &detail)
        }
        try Support.check(status, detail)
        return Measured(out.value, stdDev: out.std_dev)
    }

    /// Set one setting to a value with a standard deviation.
    public func set(_ key: String, value: Double, stdDev: Double) throws {
        var detail = rm_blackhole_detail()
        let bytes = Array(key.utf8)
        let status = bytes.withUnsafeBufferPointer {
            rm_blackhole_settings_set(pointer, $0.baseAddress, $0.count, value, stdDev, &detail)
        }
        try Support.check(status, detail)
    }

    /// Set one setting to an exact fraction.
    public func set(_ key: String, numerator: Int64, denominator: Int64) throws {
        var detail = rm_blackhole_detail()
        let bytes = Array(key.utf8)
        let status = bytes.withUnsafeBufferPointer {
            rm_blackhole_settings_set_fraction(
                pointer, $0.baseAddress, $0.count, numerator, denominator, &detail)
        }
        try Support.check(status, detail)
    }

    /// Set one setting to a named set of values.
    public func setNamed(_ key: String, setKey: String) throws {
        var detail = rm_blackhole_detail()
        let keyBytes = Array(key.utf8)
        let setBytes = Array(setKey.utf8)
        let status = keyBytes.withUnsafeBufferPointer { k in
            setBytes.withUnsafeBufferPointer { s in
                rm_blackhole_settings_set_named(
                    pointer, k.baseAddress, k.count, s.baseAddress, s.count, &detail)
            }
        }
        try Support.check(status, detail)
    }

    /// Apply a YAML text; the result is the number of settings that it changed.
    @discardableResult
    public func applyYaml(_ text: String) throws -> Int {
        var applied = 0
        var detail = rm_blackhole_detail()
        let bytes = Array(text.utf8)
        let status = bytes.withUnsafeBufferPointer {
            rm_blackhole_settings_apply_yaml(pointer, $0.baseAddress, $0.count, &applied, &detail)
        }
        try Support.check(status, detail)
        return applied
    }

    /// Apply the variables `RICEMATH_BLACKHOLE_*` of an environment; the result is the number used.
    @discardableResult
    public func applyEnvironment(_ environment: [String: String]) throws -> Int {
        var used = 0
        for (name, value) in environment.sorted(by: { $0.key < $1.key }) {
            var flag: Int32 = 0
            var detail = rm_blackhole_detail()
            let nameBytes = Array(name.utf8)
            let valueBytes = Array(value.utf8)
            let status = nameBytes.withUnsafeBufferPointer { n in
                valueBytes.withUnsafeBufferPointer { v in
                    rm_blackhole_settings_apply_env_var(
                        pointer, n.baseAddress, n.count, v.baseAddress, v.count, &flag, &detail)
                }
            }
            try Support.check(status, detail)
            used += Int(flag)
        }
        return used
    }

    /// Write the settings as YAML.
    public func yaml() throws -> String {
        var capacity = 4096
        while true {
            var buffer = [UInt8](repeating: 0, count: capacity)
            var needed = 0
            var detail = rm_blackhole_detail()
            let status = buffer.withUnsafeMutableBufferPointer {
                rm_blackhole_settings_yaml(pointer, $0.baseAddress, capacity, &needed, &detail)
            }
            if status == 4 && needed + 1 > capacity {
                capacity = needed + 1
                continue
            }
            try Support.check(status, detail)
            return String(decoding: buffer.prefix(needed), as: UTF8.self)
        }
    }

    /// A number that is the same for the same settings.
    public func fingerprint() throws -> UInt64 {
        var out: UInt64 = 0
        var detail = rm_blackhole_detail()
        try Support.check(rm_blackhole_settings_fingerprint(pointer, &out, &detail), detail)
        return out
    }

    /// Check the settings; it throws for a value that is not valid.
    public func validate() throws {
        var detail = rm_blackhole_detail()
        try Support.check(rm_blackhole_settings_validate(pointer, &detail), detail)
    }

    /// The number of settings that the library knows.
    public static func infoCount() throws -> Int {
        var out = 0
        let status = rm_blackhole_settings_info_count(&out)
        try Support.check(status, rm_blackhole_detail())
        return out
    }

    /// The description of the setting with this index (from 0).
    public static func info(_ index: Int) throws -> SettingInfo {
        var out = rm_blackhole_info()
        var detail = rm_blackhole_detail()
        try Support.check(rm_blackhole_settings_info(index, &out, &detail), detail)
        return SettingInfo(
            key: Support.text(out.key, out.key_len),
            unit: Support.text(out.unit, out.unit_len),
            citation: Support.text(out.citation, out.citation_len),
            locator: Support.text(out.locator, out.locator_len),
            text: Support.text(out.text, out.text_len),
            exact: out.exact == 1)
    }
}
