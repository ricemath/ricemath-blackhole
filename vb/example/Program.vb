Imports System.Globalization
Imports Ricemath.Blackhole

Module Program
    Sub Main()
        CultureInfo.CurrentCulture = CultureInfo.InvariantCulture

        ' A plain call.
        Console.WriteLine(Blackhole.KerrIscoRadiusRg(0.5).ToString("F6"))

        ' A call with an uncertainty: the spin 0.5 with a standard deviation of 0.01.
        Dim u As Uncertain = Blackhole.KerrIscoRadiusRgU(New Measured(0.5, 0.01))
        Console.WriteLine($"{u.Value:F6} +/- {u.StdDev:F6}")

        ' An error: the spin must be in the range -1 to 1.
        Try
            Blackhole.KerrIscoRadiusRg(2)
        Catch e As BlackholeException
            Console.WriteLine($"{e.Kind} {e.Argument}")
        End Try
    End Sub
End Module
