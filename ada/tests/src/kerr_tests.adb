with Ada.Strings.Unbounded;
with AUnit.Assertions;
with AUnit.Test_Cases;
with Ricemath_Blackhole;       use Ricemath_Blackhole;
with Ricemath_Blackhole.Kerr;  use Ricemath_Blackhole.Kerr;
with Ricemath_Blackhole.Settings; use Ricemath_Blackhole.Settings;

package body Kerr_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;

   Data_Path : constant String := Test_Support.Repo_Root & "/tests/data/kerr.tsv";

   function Close (Got, Want, Rel : Real) return Boolean is (Got = Want or else abs (Got - Want) <= Rel * abs Want);

   function Num (Text : String) return Real is (Real'Value (Text));

   --  Given the reference data of the finished languages, when it is replayed, then each value agrees to 1e-11.
   procedure Test_Replay (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Lines : constant Test_Support.Text_Vectors.Vector :=
        Test_Support.Split (Test_Support.Read_File (Data_Path), Character'Val (10));
      Rows : Natural := 0;
   begin
      for I in Lines.First_Index + 1 .. Lines.Last_Index loop
         declare
            Line : constant String := To_String (Lines (I));
         begin
            if Line'Length > 0 then
               declare
                  C    : constant Test_Support.Text_Vectors.Vector := Test_Support.Split (Line, Character'Val (9));
                  Name : constant String := To_String (C (0));
                  A    : constant Real := Num (To_String (C (1)));
                  Want : constant Real := Num (To_String (C (4)));
                  R    : Real_Result;
                  function B return Real is (Num (To_String (C (2))));
                  function D return Real is (Num (To_String (C (3))));
               begin
                  if Name = "gravitational_radius" then
                     R := Kerr_Gravitational_Radius_With (Settings_Default, A);
                  elsif Name = "horizon_radius_rg" then
                     R := Kerr_Horizon_Radius_Rg (A);
                  elsif Name = "isco_radius_rg" then
                     R := Kerr_Isco_Radius_Rg (A);
                  elsif Name = "photon_orbit_radius_rg" then
                     R := Kerr_Photon_Orbit_Radius_Rg (A);
                  elsif Name = "orbit_specific_energy" then
                     R := Kerr_Orbit_Specific_Energy (A, B);
                  elsif Name = "isco_efficiency" then
                     R := Kerr_Isco_Efficiency (A);
                  elsif Name = "spin_from_isco_efficiency" then
                     R := Kerr_Spin_From_Isco_Efficiency (A);
                  elsif Name = "orbital_frequency_hz" then
                     R := Kerr_Orbital_Frequency_Hz_With (Settings_Default, A, B, D);
                  elsif Name = "radial_epicyclic_frequency_hz" then
                     R := Kerr_Radial_Epicyclic_Frequency_Hz_With (Settings_Default, A, B, D);
                  elsif Name = "vertical_epicyclic_frequency_hz" then
                     R := Kerr_Vertical_Epicyclic_Frequency_Hz_With (Settings_Default, A, B, D);
                  else
                     Assert (False, "unknown function " & Name);
                  end if;
                  Assert (Is_Ok (R.Outcome), Line & ": " & Message (R.Outcome));
                  --  The tolerances of tests/kerr.rs: the spin from an efficiency near spin 0 has an absolute
                  --  error of a few 1e-16, and the radial epicyclic frequency loses digits near the ISCO.
                  Assert
                    (Close (R.Value, Want, (if Name = "radial_epicyclic_frequency_hz" then (if B >= 0.99 then 1.0e-6 else 1.0e-9) else 1.0e-11))
                     or else (Name = "spin_from_isco_efficiency" and then abs (R.Value - Want) < 1.0e-15),
                     Line & ": value" & R.Value'Image);
                  Rows := Rows + 1;
               end;
            end if;
         end;
      end loop;
      Assert (Rows >= 590, "the kerr rows were replayed");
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
      Expect (Kerr_Gravitational_Radius (0.0), "mass_msun");
      Expect (Kerr_Horizon_Radius_Rg (1.5), "spin");
      Expect (Kerr_Isco_Radius_Rg (-2.0), "spin");
      Expect (Kerr_Photon_Orbit_Radius_Rg (2.0), "spin");
      Expect (Kerr_Orbit_Specific_Energy (0.5, 1.0), "radius_rg");
      Expect (Kerr_Isco_Efficiency (1.5), "spin");
      Expect (Kerr_Spin_From_Isco_Efficiency (0.5), "efficiency");
      Expect (Kerr_Orbital_Frequency_Hz (-1.0, 0.5, 8.0), "mass_msun");
      Expect (Kerr_Radial_Epicyclic_Frequency_Hz (10.0, 0.5, 1.0), "radius_rg");
      Expect (Kerr_Vertical_Epicyclic_Frequency_Hz (10.0, 1.5, 8.0), "spin");
   end Test_Invalid;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Replay'Access, "kerr reference data replay");
      Register_Routine (T, Test_Invalid'Access, "kerr invalid inputs");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Kerr");
   end Name;

end Kerr_Tests;
