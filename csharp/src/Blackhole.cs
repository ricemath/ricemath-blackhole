using System.Text;

namespace Ricemath.Blackhole;

/// <summary>The functions of the library. The methods are generated from the C header; see the table <see cref="Functions"/>.</summary>
public static unsafe partial class Blackhole
{
    private static readonly Dictionary<int, string> Kinds = new()
    {
        [1] = "NullPointer",
        [2] = "Internal",
        [3] = "BadArgument",
        [4] = "BufferTooSmall",
        [10] = "OutOfRange",
        [11] = "NotFinite",
        [20] = "BadStdDev",
        [21] = "BadCorrelation",
        [22] = "Unavailable",
        [30] = "UnknownKey",
        [31] = "UnknownSet",
        [32] = "BadNumber",
        [33] = "OutOfRange",
        [34] = "NegativeStdDev",
        [35] = "BadSyntax",
        [36] = "TooDeep",
        [37] = "DuplicateKey",
        [38] = "DuplicateSection",
        [39] = "NotSupported",
    };

    internal static string Text(byte* pointer, nuint length) =>
        pointer == null || length == 0 ? string.Empty : Encoding.UTF8.GetString(pointer, (int)length);

    /// <summary>Throws a <see cref="BlackholeException"/> when the status of a C call is not 0.</summary>
    internal static void Check(int status, in Detail detail)
    {
        if (status == 0)
        {
            return;
        }

        string kind = Kinds.TryGetValue(status, out string? name) ? name : "Status" + status;
        throw new BlackholeException(kind, Text(detail.Argument, detail.ArgumentLen), Text(detail.Reason, detail.ReasonLen), (int)detail.Line);
    }

    internal static Uncertain ToUncertain(in NativeUncertain value) =>
        new(value.Value, value.StdDev, (WarningKind)value.WarningKind, Text(value.WarningInput, value.WarningInputLen));

    internal static byte[] ModeBytes(string? modeKey)
    {
        if (modeKey is null)
        {
            throw new BlackholeException("BadArgument", "modeKey", "must be a text");
        }

        return Encoding.UTF8.GetBytes(modeKey);
    }

    /// <summary>Checks the sizes and flattens the correlation matrix (row by row); null stays null.</summary>
    internal static double[]? Matrix(double[]? values, double[]? stdDevs, double[,]? correlation, int n)
    {
        if (values is null || values.Length != n)
        {
            throw new BlackholeException("BadArgument", "values", $"must have {n} numbers");
        }

        if (stdDevs is null || stdDevs.Length != n)
        {
            throw new BlackholeException("BadArgument", "stdDevs", $"must have {n} numbers");
        }

        if (correlation is null)
        {
            return null;
        }

        if (correlation.GetLength(0) != n || correlation.GetLength(1) != n)
        {
            throw new BlackholeException("BadArgument", "correlation", $"must be a {n} by {n} matrix");
        }

        var flat = new double[n * n];
        for (int i = 0; i < n; i++)
        {
            for (int j = 0; j < n; j++)
            {
                flat[(i * n) + j] = correlation[i, j];
            }
        }

        return flat;
    }
}
