Imports System.Globalization
Imports System.IO
Imports System.Reflection
Imports System.Text.RegularExpressions
Imports Ricemath.Blackhole

' Test program for the Visual Basic use of the assembly Ricemath.Blackhole. It has no test package.
Module Program
    Private Const ModeKey As String = "berti06_l2_m2_n0"
    Private Const Tolerance As Double = 0.000001

    Function Main(args As String()) As Integer
        Dim root As String = RepoRoot()
        Dim failed As Integer = 0
        Dim names As String() = {"plain", "uncertain", "propagate", "replay", "error", "page"}
        For Each name As String In names
            Try
                Select Case name
                    Case "plain" : TestPlain()
                    Case "uncertain" : TestUncertain()
                    Case "propagate" : TestPropagate()
                    Case "replay" : TestReplay(root)
                    Case "error" : TestError()
                    Case "page" : TestPage(root)
                End Select
                Console.WriteLine("PASS " & name)
            Catch e As Exception
                failed += 1
                Console.WriteLine("FAIL " & name & ": " & e.Message)
            End Try
        Next
        Console.WriteLine(If(failed = 0, "vb tests: all passed", "vb tests: " & failed.ToString(CultureInfo.InvariantCulture) & " failed"))
        Return If(failed = 0, 0, 1)
    End Function

    Private Sub Require(condition As Boolean, message As String)
        If Not condition Then Throw New InvalidOperationException(message)
    End Sub

    Private Function RepoRoot() As String
        Dim env As String = Environment.GetEnvironmentVariable("RMB_REPO_ROOT")
        If Not String.IsNullOrEmpty(env) Then Return env
        Dim dir As DirectoryInfo = New DirectoryInfo(AppContext.BaseDirectory)
        While dir IsNot Nothing AndAlso Not File.Exists(Path.Combine(dir.FullName, "capi", "include", "ricemath_blackhole.h"))
            dir = dir.Parent
        End While
        If dir Is Nothing Then Throw New InvalidOperationException("repository root not found")
        Return dir.FullName
    End Function

    Private Function Close(got As Double, want As Double) As Boolean
        If Double.IsNaN(want) OrElse Double.IsInfinity(want) Then Return got.Equals(want)
        Dim scale As Double = If(Math.Abs(want) > Tolerance, Math.Abs(want), 1.0)
        Return Math.Abs(got - want) <= Tolerance * scale
    End Function

    Private Function Parse(text As String) As Double
        Select Case text
            Case "inf" : Return Double.PositiveInfinity
            Case "-inf" : Return Double.NegativeInfinity
            Case "nan" : Return Double.NaN
            Case Else : Return Double.Parse(text, CultureInfo.InvariantCulture)
        End Select
    End Function

    ' Form: numbers only. The value is the reference value of the C# tests (tests/data/kerr.tsv, spin 0.5).
    Private Sub TestPlain()
        Require(Close(Blackhole.KerrIscoRadiusRg(0.5), 4.233002529530825), "kerr_isco_radius_rg(0.5)")
        Require(Close(Blackhole.KerrIscoRadiusRg(-1.0), 9.0), "kerr_isco_radius_rg(-1)")
        Require(Close(Blackhole.KerrHorizonRadiusRg(-1.0), 1.0), "kerr_horizon_radius_rg(-1)")
    End Sub

    ' Form: a measured number with a standard deviation. The value agrees with the plain call.
    Private Sub TestUncertain()
        Dim u As Uncertain = Blackhole.KerrIscoRadiusRgU(New Measured(0.5, 0.01))
        Require(Close(u.Value, Blackhole.KerrIscoRadiusRg(0.5)), "the value of the _u call differs")
        Require(Close(u.StdDev, 0.03914788803437801), "std dev " & u.StdDev.ToString("R", CultureInfo.InvariantCulture))
        Dim zero As Uncertain = Blackhole.KerrIscoRadiusRgU(New Measured(0.5, 0.0))
        Require(zero.StdDev = 0.0, "an exact number must give std dev 0")
    End Sub

    ' Form: arrays and a structure (the record Propagated with the gradient).
    Private Sub TestPropagate()
        Dim p As Propagated = Blackhole.KerrIscoRadiusRgPropagate({0.5}, {0.01}, Nothing)
        Require(p.Gradient.Length = 1, "the gradient has one number for each input")
        Require(Close(p.Output.Value, Blackhole.KerrIscoRadiusRg(0.5)), "the output differs from the plain value")
        Require(Close(p.Output.StdDev, Math.Abs(p.Gradient(0)) * 0.01), "std dev is gradient times input std dev")
    End Sub

    ' Replay of the reference rows of tests/data, at the tolerance of the C# tests (1e-6).
    Private Sub TestReplay(root As String)
        Dim map As New Dictionary(Of String, FunctionInfo)
        For Each f As FunctionInfo In Blackhole.Functions
            Dim key As String = f.Name.Substring(f.Module.Length + 1)
            If Not map.ContainsKey(key) Then map.Add(key, f)
        Next
        Dim total As Integer = 0
        Dim checkedRows As Integer = 0
        Dim files As String() = Directory.GetFiles(Path.Combine(root, "tests", "data"), "*.tsv")
        Array.Sort(files, StringComparer.Ordinal)
        For Each path As String In files
            For Each line As String In File.ReadAllLines(path)
                Dim cells As String() = line.Split(ControlChars.Tab)
                If cells(0) = "function" Then Continue For
                Dim id As String() = cells(0).Split(":"c)
                Dim fn As FunctionInfo = Nothing
                If Not map.TryGetValue(id(0), fn) Then Continue For
                Dim n As Integer = fn.InputCount
                Dim value As String = Nothing
                For i As Integer = n + 1 To cells.Length - 1
                    If cells(i).Length > 0 Then
                        value = cells(i)
                        Exit For
                    End If
                Next
                If value Is Nothing Then Continue For
                Dim x(n - 1) As Double
                For i As Integer = 0 To n - 1
                    x(i) = Parse(cells(i + 1))
                Next
                total += 1
                Dim mode As String = Nothing
                If id.Length > 1 Then
                    mode = id(1)
                ElseIf fn.TakesModeKey Then
                    mode = ModeKey
                End If
                Dim got As Double
                Try
                    got = fn.PlainCall(mode, x, Nothing)
                Catch ex As BlackholeException
                    Continue For ' a row outside the range of the function
                End Try
                checkedRows += 1
                Dim want As Double = Parse(value)
                Require(Close(got, want), fn.Name & " gave " & got.ToString("R", CultureInfo.InvariantCulture) &
                        ", the reference is " & want.ToString("R", CultureInfo.InvariantCulture))
            Next
        Next
        Require(total > 100, "too few reference rows: " & total.ToString(CultureInfo.InvariantCulture))
        Require(checkedRows * 10 > total * 9, "only " & checkedRows.ToString(CultureInfo.InvariantCulture) & " of " & total.ToString(CultureInfo.InvariantCulture) & " rows were checked")
    End Sub

    ' A rejected input: the exception has the kind and the field.
    Private Sub TestError()
        Dim caught As BlackholeException = Nothing
        Try
            Blackhole.KerrIscoRadiusRg(2.0)
        Catch e As BlackholeException
            caught = e
        End Try
        Require(caught IsNot Nothing, "no BlackholeException for spin 2")
        Require(caught.Kind = "OutOfRange" AndAlso caught.Argument = "spin", "got " & caught.Kind & " " & caught.Argument)
        Dim bad As BlackholeException = Nothing
        Try
            Blackhole.KerrIscoRadiusRgU(New Measured(0.5, -1.0))
        Catch e As BlackholeException
            bad = e
        End Try
        Require(bad IsNot Nothing AndAlso bad.Kind = "BadStdDev", "a negative std dev must give BadStdDev")
    End Sub

    ' The page: the mark, the example equals the file, and each function name of the page exists in the assembly.
    Private Sub TestPage(root As String)
        Dim page As String = File.ReadAllText(Path.Combine(root, "vb", "README.md"))
        Require(page.Contains("<!-- user-page -->"), "the page has no mark")
        Require(Not page.Contains("<!-- package: in preparation -->"), "the page is still in preparation")
        Dim code As Match = Regex.Match(page, "```vb\n(.*?)```", RegexOptions.Singleline)
        Require(code.Success, "the page has no vb block")
        Require(code.Groups(1).Value = File.ReadAllText(Path.Combine(root, "vb", "example", "Program.vb")),
                "the code block differs from vb/example/Program.vb")
        Dim count As Integer = 0
        For Each m As Match In Regex.Matches(page, "^\| `([A-Z]\w+)` \|", RegexOptions.Multiline)
            Dim name As String = m.Groups(1).Value
            count += 1
            Require(GetType(Blackhole).GetMethod(name, BindingFlags.Public Or BindingFlags.Static) IsNot Nothing,
                    "the page names a function that the assembly lacks: " & name)
        Next
        Require(count > 50, "the page table has too few functions: " & count.ToString(CultureInfo.InvariantCulture))
        Require(Not page.Contains("not written yet"), "the page has 'not written yet'")
    End Sub
End Module
