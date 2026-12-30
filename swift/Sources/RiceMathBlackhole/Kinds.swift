// DO NOT EDIT. Written by tools/gen_swift.py from capi/include/ricemath_blackhole.h.

/// The functions of the C library.
public enum Blackhole {}

/// The kind of an error.
public enum BlackholeErrorKind: Int32, Sendable {
    case nullPointer = 1
    case internalError = 2
    case badArgument = 3
    case bufferTooSmall = 4
    case outOfRange = 10
    case notFinite = 11
    case badStdDev = 20
    case badCorrelation = 21
    case unavailable = 22
    case configUnknownKey = 30
    case configUnknownSet = 31
    case configBadNumber = 32
    case configOutOfRange = 33
    case configNegativeStdDev = 34
    case configBadSyntax = 35
    case configTooDeep = 36
    case configDuplicateKey = 37
    case configDuplicateSection = 38
    case configNotSupported = 39
    /// A status code that this version does not know.
    case unknownStatus = -1
}
