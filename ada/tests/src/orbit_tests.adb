with Ada.Strings.Unbounded;
with AUnit.Assertions;
with AUnit.Test_Cases;
with Ricemath_Blackhole;          use Ricemath_Blackhole;
with Ricemath_Blackhole.Orbit;      use Ricemath_Blackhole.Orbit;
with Ricemath_Blackhole.Settings; use Ricemath_Blackhole.Settings;

package body Orbit_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;

   Data_Path : constant String := Test_Support.Repo_Root & "/tests/data/orbit.tsv";

   function Close (Got, Want, Rel : Real) return Boolean is (Got = Want or else abs (Got - Want) <= Rel * abs Want);

   function Num (Text : String) return Real is (Real'Value (Text));

   --  Given the reference data of the finished languages, when it is replayed, then each value agrees to 1e-10.
   procedure Test_Replay (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Lines : constant Test_Support.Text_Vectors.Vector :=
        Test_Support.Split (Test_Support.Read_File (Data_Path), Character'Val (10));
      Rows : Natural := 0;
   begin
      for I in Lines.First_Index .. Lines.Last_Index loop
         declare
            Line : constant String := To_String (Lines (I));
         begin
            if Line'Length > 0 and then Line (Line'First) in 'a' .. 'z' then
               declare
                  C    : constant Test_Support.Text_Vectors.Vector := Test_Support.Split (Line, Character'Val (9));
                  Name : constant String := To_String (C (0));
                  function A (K : Natural) return Real is (Num (To_String (C (K))));
                  R    : Real_Result;
                  Want : constant Real := A (7);
               begin
                  if Name = "orbital_period_yr" then
                     R := Orbit_Orbital_Period_Yr_With (Settings_Default, A (1), A (2));
                  elsif Name = "eccentric_anomaly_rad" then
                     R := Orbit_Eccentric_Anomaly_Rad (A (1), A (2));
                  elsif Name = "true_anomaly_rad" then
                     R := Orbit_True_Anomaly_Rad (A (1), A (2));
                  elsif Name = "sky_offset_north_arcsec" then
                     R := Orbit_Sky_Offset_North_Arcsec (A (1), A (2), A (3), A (4), A (5), A (6));
                  elsif Name = "sky_offset_east_arcsec" then
                     R := Orbit_Sky_Offset_East_Arcsec (A (1), A (2), A (3), A (4), A (5), A (6));
                  elsif Name = "radial_velocity_km_s" or else Name = "check_rv" then
                     R := Orbit_Radial_Velocity_Km_S_With (Settings_Default, A (1), A (2), A (3), A (4), A (5), A (6));
                  elsif Name = "schwarzschild_precession_rad" or else Name = "check_precession" then
                     R := Orbit_Schwarzschild_Precession_Rad_With (Settings_Default, A (1), A (2), A (3));
                  elsif Name = "relativistic_redshift" or else Name = "check_redshift" then
                     R := Orbit_Relativistic_Redshift_With (Settings_Default, A (1), A (2), A (3), A (4));
                  elsif Name = "roemer_delay_s" then
                     R := Orbit_Roemer_Delay_S_With (Settings_Default, A (1), A (2), A (3), A (4), A (5));
                  elsif Name = "shapiro_delay_s" then
                     R := Orbit_Shapiro_Delay_S_With (Settings_Default, A (1), A (2), A (3), A (4), A (5));
                  else
                     raise Constraint_Error with "unknown orbit row " & Name;
                  end if;
                  Assert (Is_Ok (R.Outcome), Line & ": " & Message (R.Outcome));
                  --  A check_precession row is the limit of the exact orbit; its tolerance is that of tests/orbit.rs.
                  Assert (Close (R.Value, Want,
                                 (if Name /= "check_precession" then 1.0e-10
                                  elsif A (2) < 2000.0 then 1.5e-2 else 1.5e-4)),
                          Line & ": value" & R.Value'Image);
                  Rows := Rows + 1;
               end;
            end if;
         end;
      end loop;
      Assert (Rows >= 40, "the orbit rows were replayed");
   end Test_Replay;

   procedure Expect (R : Real_Result; Argument : String) is
   begin
      Assert (R.Outcome.Status = Out_Of_Range, Argument & ": status " & Kind_Name (R.Outcome.Status));
      Assert (To_String (R.Outcome.Argument) = Argument, "argument " & To_String (R.Outcome.Argument));
   end Expect;

   --  Given a bad input, when each function is called, then the caller gets OutOfRange and the argument name.
   procedure Test_Invalid (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
   begin
      Expect (Orbit_Orbital_Period_Yr (0.0, 1.0), "mass_msun");
      Expect (Orbit_Eccentric_Anomaly_Rad (0.5, 1.0), "eccentricity");
      Expect (Orbit_True_Anomaly_Rad (0.5, -0.1), "eccentricity");
      Expect (Orbit_Sky_Offset_North_Arcsec (0.0, 0.5, 1.0, 0.7, 2.0, 0.8), "semi_major_axis_arcsec");
      Expect (Orbit_Sky_Offset_East_Arcsec (0.1, 0.5, 4.0, 0.7, 2.0, 0.8), "inclination_rad");
      Expect (Orbit_Radial_Velocity_Km_S (4.0e6, 1000.0, 1.5, 1.2, 0.7, 0.9), "eccentricity");
      Expect (Orbit_Schwarzschild_Precession_Rad (4.0e6, -1.0, 0.5), "semi_major_axis_au");
      Expect (Orbit_Relativistic_Redshift (-4.0e6, 1000.0, 0.5, 0.9), "mass_msun");
      Expect (Orbit_Roemer_Delay_S (1000.0, 0.5, 4.0, 0.7, 0.9), "inclination_rad");
      Expect (Orbit_Shapiro_Delay_S (0.0, 0.5, 1.2, 0.7, 0.9), "mass_msun");
   end Test_Invalid;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Replay'Access, "orbit reference data replay");
      Register_Routine (T, Test_Invalid'Access, "orbit invalid inputs");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Orbit");
   end Name;

end Orbit_Tests;
