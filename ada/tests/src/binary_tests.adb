with Ada.Strings.Unbounded;
with AUnit.Assertions;
with AUnit.Test_Cases;
with Ricemath_Blackhole;          use Ricemath_Blackhole;
with Ricemath_Blackhole.Binary;   use Ricemath_Blackhole.Binary;
with Ricemath_Blackhole.Settings; use Ricemath_Blackhole.Settings;

package body Binary_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;

   Data_Path : constant String := Test_Support.Repo_Root & "/tests/data/binary.tsv";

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
                  Hit  : Boolean := True;
               begin
                  if Name = "chirp_mass_msun" then
                     R := Binary_Chirp_Mass_Msun (Num (To_String (C (1))), Num (To_String (C (2))));
                  elsif Name = "eccentricity_enhancement" then
                     R := Binary_Eccentricity_Enhancement (Num (To_String (C (1))));
                  elsif Name = "merger_time_yr" then
                     R := Binary_Merger_Time_Yr_With
                       (Settings_Default, Num (To_String (C (1))), Num (To_String (C (2))),
                        Num (To_String (C (3))), Num (To_String (C (4))));
                  elsif Name = "stellar_hardening_time_yr" then
                     R := Binary_Stellar_Hardening_Time_Yr_With
                       (Settings_Default, Num (To_String (C (1))), Num (To_String (C (2))),
                        Num (To_String (C (3))), Num (To_String (C (4))));
                  else
                     Hit := False;
                  end if;
                  if Hit then
                     Assert (Is_Ok (R.Outcome), Line & ": " & Message (R.Outcome));
                     Assert (Close (R.Value, Num (To_String (C (5))), 1.0e-11), Line & ": value" & R.Value'Image);
                     Rows := Rows + 1;
                  end if;
               end;
            end if;
         end;
      end loop;
      Assert (Rows >= 15, "the binary rows were replayed");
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
      Expect (Binary_Chirp_Mass_Msun (0.0, 1.0e6), "mass1_msun");
      Expect (Binary_Eccentricity_Enhancement (1.0), "eccentricity");
      Expect (Binary_Merger_Time_Yr (1.0e8, 1.0e8, 0.01, -0.1), "eccentricity");
      Expect (Binary_Merger_Time_Yr_With (Settings_Default, 1.0e8, 1.0e8, 0.0, 0.1), "semi_major_axis_pc");
      Expect (Binary_Stellar_Hardening_Time_Yr (1.0, 1.0e5, 200.0, 0.0), "hardening_rate");
      Expect (Binary_Stellar_Hardening_Time_Yr_With (Settings_Default, 1.0, -1.0, 200.0, 16.0),
              "stellar_density_msun_pc3");
   end Test_Invalid;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Replay'Access, "binary reference data replay");
      Register_Routine (T, Test_Invalid'Access, "binary invalid inputs");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Binary");
   end Name;

end Binary_Tests;
