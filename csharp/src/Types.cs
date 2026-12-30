using System.Runtime.InteropServices;

namespace Ricemath.Blackhole;

/// <summary>A number with its standard deviation. A standard deviation of 0 means an exact number.</summary>
public readonly record struct Measured(double Value, double StdDev);

/// <summary>The kind of a warning of an uncertain result.</summary>
public enum WarningKind
{
    /// <summary>No warning.</summary>
    None = 0,

    /// <summary>An input is near the limit of the range of the formula.</summary>
    NearLimit = 1,

    /// <summary>An input is outside the range of the calibration.</summary>
    OutsideCalibration = 2,
}

/// <summary>The result of an uncertain call: value, standard deviation and the warning (a field, never an error).</summary>
public readonly record struct Uncertain(double Value, double StdDev, WarningKind Warning, string WarningInput);

/// <summary>The result of a propagate call: the uncertain output and the partial derivative for each input.</summary>
public readonly record struct Propagated(Uncertain Output, double[] Gradient);

/// <summary>One function of the C header with its three forms as delegates.</summary>
public sealed record FunctionInfo(
    string Name,
    string Module,
    int InputCount,
    bool TakesModeKey,
    Func<string?, double[], Settings?, double> PlainCall,
    Func<string?, Measured[], Settings?, Uncertain> UncertainCall,
    Func<string?, double[], double[], double[,]?, Settings?, Propagated> PropagateCall);

/// <summary>The text of one setting, with its value, as <see cref="Settings.Describe"/> gives it.</summary>
public readonly record struct SettingInfo(
    string Key, double Value, double StdDev, string Unit, string Citation, string Locator, string Text);

/// <summary>The settings after a text was applied, and the number of lines applied.</summary>
public readonly record struct ApplyResult(Settings Settings, int Applied);

/// <summary>An error of the library: the kind, the name of the argument and the reason.</summary>
public sealed class BlackholeException : Exception
{
    /// <summary>Makes an error.</summary>
    public BlackholeException(string kind, string argument, string reason, int line = 0)
        : base(argument.Length > 0 ? $"{kind}: {reason} ({argument})" : $"{kind}: {reason}")
    {
        Kind = kind;
        Argument = argument;
        Reason = reason;
        Line = line;
    }

    /// <summary>The kind, for example <c>OutOfRange</c> or <c>BadStdDev</c>.</summary>
    public string Kind { get; }

    /// <summary>The name of the argument that is wrong; empty when there is none.</summary>
    public string Argument { get; }

    /// <summary>The reason, in words.</summary>
    public string Reason { get; }

    /// <summary>The line of the config text that is wrong; 0 for a call that is not a text.</summary>
    public int Line { get; }
}

[StructLayout(LayoutKind.Sequential)]
internal unsafe struct Detail
{
    public int Kind;
    public byte* Argument;
    public nuint ArgumentLen;
    public byte* Reason;
    public nuint ReasonLen;
    public uint Line;
    public uint Start;
    public uint End;
}

[StructLayout(LayoutKind.Sequential)]
internal unsafe struct NativeUncertain
{
    public double Value;
    public double StdDev;
    public int WarningKind;
    public byte* WarningInput;
    public nuint WarningInputLen;
}

[StructLayout(LayoutKind.Sequential)]
internal unsafe struct NativeInfo
{
    public byte* Key;
    public nuint KeyLen;
    public byte* Unit;
    public nuint UnitLen;
    public byte* Citation;
    public nuint CitationLen;
    public byte* Locator;
    public nuint LocatorLen;
    public byte* Text;
    public nuint TextLen;
    public int Exact;
}
