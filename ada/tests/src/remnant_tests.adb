with Ada.Strings.Unbounded;
with AUnit.Assertions;
with AUnit.Test_Cases;
with Ricemath_Blackhole;          use Ricemath_Blackhole;
with Ricemath_Blackhole.Remnant;      use Ricemath_Blackhole.Remnant;
with Ricemath_Blackhole.Settings; use Ricemath_Blackhole.Settings;

package body Remnant_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;

   Data_Path : constant String := Test_Support.Repo_Root & "/tests/data/remnant.tsv";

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
            if Line'Length > 0 and then Line (Line'First) in 'a' .. 'z'
              and then Line (Line'First .. Line'First + 4) /= "check" then
               declare
                  C    : constant Test_Support.Text_Vectors.Vector := Test_Support.Split (Line, Character'Val (9));
                  Name : constant String := To_String (C (0));
                  function A (K : Natural) return Real is (Num (To_String (C (K))));
                  R    : Real_Result;
                  Want : constant Real := A (8);
               begin
                  if Name = "final_spin_aligned" then
                     R := Remnant_Final_Spin_Aligned_With (Settings_Default, A (1), A (2), A (3));
                  elsif Name = "final_spin" then
                     R := Remnant_Final_Spin_With (Settings_Default, A (1), A (2), A (3), A (4), A (5), A (6));
                  elsif Name = "final_mass_fraction" then
                     R := Remnant_Final_Mass_Fraction_With (Settings_Default, A (1), A (2), A (3));
                  elsif Name = "recoil_speed_km_s" then
                     R := Remnant_Recoil_Speed_Km_S_With
                       (Settings_Default, A (1), A (2), A (3), A (4), A (5), A (6), A (7));
                  elsif Name'Length > 17 and then Name (Name'First .. Name'First + 16) = "qnm_frequency_hz:" then
                     R := Remnant_Qnm_Frequency_Hz_With
                       (Settings_Default, Name (Name'First + 17 .. Name'Last), A (1), A (2));
                  elsif Name'Length > 19 and then Name (Name'First .. Name'First + 18) = "qnm_quality_factor:" then
                     R := Remnant_Qnm_Quality_Factor (Name (Name'First + 19 .. Name'Last), A (1));
                  else
                     raise Constraint_Error with "unknown remnant row " & Name;
                  end if;
                  Assert (Is_Ok (R.Outcome), Line & ": " & Message (R.Outcome));
                  Assert (Close (R.Value, Want, 1.0e-10), Line & ": value" & R.Value'Image);
                  Rows := Rows + 1;
               end;
            end if;
         end;
      end loop;
      Assert (Rows >= 30, "the remnant rows were replayed");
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
      Expect (Remnant_Final_Spin_Aligned (0.0, 0.0, 0.0), "mass_ratio");
      Expect (Remnant_Final_Spin (1.0, 1.5, 0.0, 0.4, 1.2, 0.9), "spin1");
      Expect (Remnant_Final_Mass_Fraction (1.0, 0.0, 2.0), "spin2_parallel");
      Expect (Remnant_Recoil_Speed_Km_S (0.5, 0.7, 0.4, 0.8, 4.0, 0.6, 0.3), "tilt2_rad");
      Expect (Remnant_Qnm_Frequency_Hz ("berti06_l2_m2_n0", 0.0, 0.5), "mass_final_msun");
      Expect (Remnant_Qnm_Quality_Factor ("berti06_l2_m2_n0", 1.0), "spin_final");
      declare
         R : constant Real_Result := Remnant_Qnm_Quality_Factor ("no_such_mode", 0.5);
      begin
         Assert (R.Outcome.Status = Unknown_Set and then To_String (R.Outcome.Argument) = "mode_key",
                 "unknown mode key");
      end;
   end Test_Invalid;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Replay'Access, "remnant reference data replay");
      Register_Routine (T, Test_Invalid'Access, "remnant invalid inputs");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Remnant");
   end Name;

end Remnant_Tests;
