with Ada.Strings.Unbounded;
with AUnit.Assertions;
with AUnit.Test_Cases;
with Ricemath_Blackhole;       use Ricemath_Blackhole;
with Ricemath_Blackhole.Gw; use Ricemath_Blackhole.Gw;
with Ricemath_Blackhole.Settings; use Ricemath_Blackhole.Settings;

package body Gw_Tests is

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
                  Want : Real;
               begin
                  if Name = "gw_frequency_hz" then
                     R := Gw_Gw_Frequency_Hz_With (Settings_Default, Num (To_String (C (1))), Num (To_String (C (2))));
                  elsif Name = "strain_amplitude_face_on" then
                     R := Gw_Strain_Amplitude_Face_On_With
                       (Settings_Default, Num (To_String (C (1))), Num (To_String (C (2))), Num (To_String (C (3))));
                  elsif Name = "background_characteristic_strain" then
                     R := Gw_Background_Characteristic_Strain
                       (Num (To_String (C (1))), Num (To_String (C (2))), Num (To_String (C (3))),
                        Num (To_String (C (4))));
                  elsif Name = "hellings_downs" then
                     R := Gw_Hellings_Downs (Num (To_String (C (1))));
                  else
                     R := (Value => 0.0, Outcome => Success);
                  end if;
                  Want := (if Name in "gw_frequency_hz" | "strain_amplitude_face_on" | "background_characteristic_strain" | "hellings_downs" then Num (To_String (C (5))) else 0.0);
                  if R.Value /= 0.0 or else Want /= 0.0 then
                     Assert (Is_Ok (R.Outcome), Line & ": " & Message (R.Outcome));
                     Assert (Close (R.Value, Want, 1.0e-11), Line & ": value" & R.Value'Image);
                     Rows := Rows + 1;
                  end if;
               end;
            end if;
         end;
      end loop;
      Assert (Rows >= 13, "the gw rows were replayed");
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
      Expect (Gw_Gw_Frequency_Hz (0.0, 0.0), "orbital_period_yr");
      Expect (Gw_Gw_Frequency_Hz (1.0, -0.5), "redshift");
      Expect (Gw_Strain_Amplitude_Face_On (1.0e9, 1.0e-8, 0.0), "distance_mpc");
      Expect (Gw_Background_Characteristic_Strain (1.0e-8, 1.0e-15, 0.0, -0.5), "reference_frequency_hz");
      Expect (Gw_Hellings_Downs (4.0), "separation_rad");
   end Test_Invalid;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Replay'Access, "gw reference data replay");
      Register_Routine (T, Test_Invalid'Access, "gw invalid inputs");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Gw");
   end Name;

end Gw_Tests;
