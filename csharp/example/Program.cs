using System.Globalization;
using Ricemath.Blackhole;

CultureInfo.CurrentCulture = CultureInfo.InvariantCulture;

// A plain call.
Console.WriteLine(Blackhole.KerrIscoRadiusRg(0.5).ToString("F6"));

// A call with an uncertainty: the spin 0.5 with a standard deviation of 0.01.
Uncertain u = Blackhole.KerrIscoRadiusRgU(new Measured(0.5, 0.01));
Console.WriteLine($"{u.Value:F6} +/- {u.StdDev:F6}");

// An error: the spin must be in the range -1 to 1.
try
{
    Blackhole.KerrIscoRadiusRg(2);
}
catch (BlackholeException e)
{
    Console.WriteLine($"{e.Kind} {e.Argument}");
}

// A setting: a new speed of light changes the gravitational radius.
Settings s = Settings.Defaults().With("constants.speed_of_light", 3e8);
Console.WriteLine(Blackhole.KerrGravitationalRadius(1, s).ToString("F3"));
