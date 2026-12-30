import CRiceMathBlackhole

/// A number with its standard deviation.
public struct Measured: Sendable, Equatable {
    /// The value.
    public var value: Double
    /// The standard deviation.
    public var stdDev: Double

    /// Make a measured number.
    public init(_ value: Double, stdDev: Double) {
        self.value = value
        self.stdDev = stdDev
    }
}

/// The kind of a warning of a result with a standard deviation.
public enum WarningKind: Int32, Sendable {
    /// An input is near the limit of its range.
    case nearLimit = 1
    /// An input is outside the range of the calibration.
    case outsideCalibration = 2
}

/// A note about a result: the kind and the name of the input.
public struct Warning: Sendable, Equatable {
    /// The kind of the warning.
    public let kind: WarningKind
    /// The name of the input of the warning.
    public let input: String
}

/// A result with a standard deviation and a note.
public struct Uncertain: Sendable, Equatable {
    /// The value.
    public let value: Double
    /// The standard deviation.
    public let stdDev: Double
    /// The note, or nil.
    public let warning: Warning?

    /// The result as the input of the next call.
    public var measured: Measured { Measured(value, stdDev: stdDev) }
}

/// A result with a standard deviation and the partial derivatives for each input.
public struct Propagated: Sendable, Equatable {
    /// The result.
    public let result: Uncertain
    /// The partial derivative of the value for each input.
    public let gradient: [Double]
}

/// The error of a call: the kind, the name of the wrong argument and the reason.
public struct BlackholeError: Error, Sendable, Equatable, CustomStringConvertible {
    /// The kind of the error.
    public let kind: BlackholeErrorKind
    /// The status code of the C library.
    public let status: Int32
    /// The name of the wrong argument.
    public let argument: String
    /// The reason.
    public let reason: String
    /// The line of a config text (first line 1), or 0.
    public let line: Int

    /// The error as text.
    public var description: String { "\(kind) \(argument): \(reason)" }
}

/// Helpers for the generated functions.
enum Support {
    static func text(_ pointer: UnsafePointer<UInt8>?, _ count: Int) -> String {
        guard let pointer, count > 0 else { return "" }
        return String(decoding: UnsafeBufferPointer(start: pointer, count: count), as: UTF8.self)
    }

    static func check(_ status: Int32, _ detail: rm_blackhole_detail) throws {
        if status == 0 { return }
        throw BlackholeError(
            kind: BlackholeErrorKind(rawValue: status) ?? .unknownStatus,
            status: status,
            argument: text(detail.argument, detail.argument_len),
            reason: text(detail.reason, detail.reason_len),
            line: Int(detail.line))
    }

    static func argumentError(_ name: String, _ reason: String) -> BlackholeError {
        BlackholeError(
            kind: .badArgument, status: 3, argument: name, reason: reason, line: 0)
    }

    static func measured(_ m: Measured) -> rm_blackhole_measured {
        rm_blackhole_measured(value: m.value, std_dev: m.stdDev)
    }

    static func uncertain(_ u: rm_blackhole_uncertain) -> Uncertain {
        var warning: Warning?
        if let kind = WarningKind(rawValue: u.warning_kind) {
            warning = Warning(kind: kind, input: text(u.warning_input, u.warning_input_len))
        }
        return Uncertain(value: u.value, stdDev: u.std_dev, warning: warning)
    }

    static func withBytes(
        _ text: String, _ body: (UnsafePointer<UInt8>?, Int) -> Int32
    ) -> Int32 {
        let bytes = Array(text.utf8)
        return bytes.withUnsafeBufferPointer { body($0.baseAddress, $0.count) }
    }

    /// Check the arrays of a propagate call: `count` inputs, an optional `count` by `count` matrix.
    static func checkPropagate(
        _ values: [Double], _ stdDevs: [Double], _ correlation: [Double]?, count: Int
    ) throws {
        if values.count != count {
            throw argumentError("values", "needs \(count) numbers, got \(values.count)")
        }
        if stdDevs.count != count {
            throw argumentError("stdDevs", "needs \(count) numbers, got \(stdDevs.count)")
        }
        if let correlation, correlation.count != count * count {
            throw argumentError(
                "correlation", "needs \(count * count) numbers (row by row), got \(correlation.count)")
        }
    }

    /// Check that the arrays of a batch call have the same length.
    static func checkBatch(_ names: [String], _ arrays: [[Double]]) throws {
        for (name, array) in zip(names, arrays) where array.count != arrays[0].count {
            throw argumentError(name, "has \(array.count) numbers, \(names[0]) has \(arrays[0].count)")
        }
    }

    /// Give the pointers of copies of the arrays (nil for a nil array) to `body`.
    static func withArrays<R>(
        _ arrays: [[Double]?], _ body: ([UnsafePointer<Double>?]) -> R
    ) -> R {
        var made: [UnsafeMutablePointer<Double>?] = []
        for array in arrays {
            guard let array else {
                made.append(nil)
                continue
            }
            let pointer = UnsafeMutablePointer<Double>.allocate(capacity: max(array.count, 1))
            pointer.initialize(from: array, count: array.count)
            made.append(pointer)
        }
        defer { for pointer in made { pointer?.deallocate() } }
        return body(made.map { $0.map { UnsafePointer($0) } })
    }
}
