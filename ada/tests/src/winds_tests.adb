with Ada.Strings.Unbounded;
with AUnit.Assertions;
with AUnit.Test_Cases;
with Ricemath_Blackhole;       use Ricemath_Blackhole;
with Ricemath_Blackhole.Winds; use Ricemath_Blackhole.Winds;
with Ricemath_Blackhole.Settings; use Ricemath_Blackhole.Settings;

package body Winds_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;

   Data_Path : constant String := Test_Support.Repo_Root & "/tests/data/winds.tsv";

   function Close (Got, Want, Rel : Real) return Boolean is (Got = Want or else abs (Got - Want) <= Rel * abs Want);

   function Num (Text : String) return Real is (Real'Value (Text));

   --  Given the reference data of the finished languages, when it is replayed, then each value agrees to 1e-11.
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
            if Line'Length > 0 then
               declare
                  C    : constant Test_Support.Text_Vectors.Vector := Test_Support.Split (Line, Character'Val (9));
                  Name : constant String := To_String (C (0));
                  R    : Real_Result;
                  Want : Real;
               begin
                  if Name = "momentum_driven_critical_mass_msun" then
                     R := Winds_Momentum_Driven_Critical_Mass_Msun_With (Settings_Default, Num (To_String (C (1))), Num (To_String (C (2))));
                     Want := Num (To_String (C (6)));
                  elsif Name = "energy_driven_shell_speed_km_s" then
                     R := Winds_Energy_Driven_Shell_Speed_Km_S_With
                       (Settings_Default, Num (To_String (C (1))), Num (To_String (C (2))), Num (To_String (C (3))));
                     Want := Num (To_String (C (6)));
                  elsif Name = "energy_driven_outflow_speed_km_s" then
                     R := Winds_Energy_Driven_Outflow_Speed_Km_S_With
                       (Settings_Default, Num (To_String (C (1))), Num (To_String (C (2))), Num (To_String (C (3))),
                        Num (To_String (C (4))));
                     Want := Num (To_String (C (6)));
                  else
                     R := (Value => 0.0, Outcome => Success);
                     Want := 0.0;
                  end if;
                  if R.Value /= 0.0 or else Want /= 0.0 then
                     Assert (Is_Ok (R.Outcome), Line & ": " & Message (R.Outcome));
                     Assert (Close (R.Value, Want, 1.0e-11), Line & ": value" & R.Value'Image);
                     Rows := Rows + 1;
                  end if;
               end;
            end if;
         end;
      end loop;
      Assert (Rows >= 9, "the winds rows were replayed");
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
      Expect (Winds_Momentum_Driven_Critical_Mass_Msun (0.0, 0.16), "velocity_dispersion_km_s");
      Expect (Winds_Momentum_Driven_Critical_Mass_Msun (200.0, 1.5), "gas_fraction");
      Expect (Winds_Energy_Driven_Shell_Speed_Km_S (200.0, -1.0, 1.0), "eddington_ratio");
      Expect (Winds_Energy_Driven_Outflow_Speed_Km_S (200.0, 1.0, 1.0, 1.7), "adiabatic_index");
   end Test_Invalid;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Replay'Access, "winds reference data replay");
      Register_Routine (T, Test_Invalid'Access, "winds invalid inputs");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Winds");
   end Name;

end Winds_Tests;
