with Ada.Strings.Unbounded;
with AUnit.Assertions;
with AUnit.Test_Cases;
with Ricemath_Blackhole;          use Ricemath_Blackhole;
with Ricemath_Blackhole.Tde;      use Ricemath_Blackhole.Tde;
with Ricemath_Blackhole.Settings; use Ricemath_Blackhole.Settings;

package body Tde_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;

   Data_Path : constant String := Test_Support.Repo_Root & "/tests/data/tde.tsv";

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
                  Want : constant Real := A (5);
               begin
                  if Name = "tidal_radius" then
                     R := Tde_Tidal_Radius_With (Settings_Default, A (1), A (2), A (3));
                  elsif Name = "tidal_radius_rg" then
                     R := Tde_Tidal_Radius_Rg_With (Settings_Default, A (1), A (2), A (3));
                  elsif Name = "penetration_factor" then
                     R := Tde_Penetration_Factor_With (Settings_Default, A (1), A (2), A (3), A (4));
                  elsif Name = "hills_mass_msun" then
                     R := Tde_Hills_Mass_Msun_With (Settings_Default, A (1), A (2));
                  elsif Name = "debris_energy_spread" then
                     R := Tde_Debris_Energy_Spread_With (Settings_Default, A (1), A (2), A (3));
                  elsif Name = "fallback_time_yr" then
                     R := Tde_Fallback_Time_Yr_With (Settings_Default, A (1), A (2), A (3));
                  elsif Name = "peak_fallback_rate_msun_yr" then
                     R := Tde_Peak_Fallback_Rate_Msun_Yr_With (Settings_Default, A (1), A (2), A (3));
                  elsif Name = "fallback_rate_msun_yr" then
                     R := Tde_Fallback_Rate_Msun_Yr_With (Settings_Default, A (1), A (2), A (3), A (4));
                  elsif Name = "peak_fallback_eddington_ratio" then
                     R := Tde_Peak_Fallback_Eddington_Ratio_With (Settings_Default, A (1), A (2), A (3));
                  elsif Name = "super_eddington_end_time_yr" then
                     R := Tde_Super_Eddington_End_Time_Yr_With (Settings_Default, A (1), A (2), A (3));
                  else
                     raise Constraint_Error with "unknown tde row " & Name;
                  end if;
                  Assert (Is_Ok (R.Outcome), Line & ": " & Message (R.Outcome));
                  Assert (Close (R.Value, Want, 1.0e-10), Line & ": value" & R.Value'Image);
                  Rows := Rows + 1;
               end;
            end if;
         end;
      end loop;
      Assert (Rows >= 36, "the tde rows were replayed");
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
      Expect (Tde_Tidal_Radius (0.0, 1.0, 1.0), "mass_msun");
      Expect (Tde_Tidal_Radius_Rg (1.0e6, -1.0, 1.0), "star_mass_msun");
      Expect (Tde_Penetration_Factor (1.0e6, 1.0, 1.0, 0.0), "pericentre_radius");
      Expect (Tde_Hills_Mass_Msun (1.0, 0.0), "star_radius_rsun");
      Expect (Tde_Debris_Energy_Spread (1.0e6, 1.0, -1.0), "star_radius_rsun");
      Expect (Tde_Fallback_Time_Yr (-1.0, 1.0, 1.0), "mass_msun");
      Expect (Tde_Peak_Fallback_Rate_Msun_Yr (1.0e6, 0.0, 1.0), "star_mass_msun");
      Expect (Tde_Fallback_Rate_Msun_Yr (0.0, 1.0e6, 1.0, 1.0), "time_yr");
      Expect (Tde_Peak_Fallback_Eddington_Ratio (1.0e6, 1.0, 0.0), "star_radius_rsun");
      Expect (Tde_Super_Eddington_End_Time_Yr (0.0, 1.0, 1.0), "mass_msun");
   end Test_Invalid;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Replay'Access, "tde reference data replay");
      Register_Routine (T, Test_Invalid'Access, "tde invalid inputs");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Tde");
   end Name;

end Tde_Tests;
