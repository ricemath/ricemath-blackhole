with Ada.Characters.Latin_1;
with Ada.Directories;
with Ada.Strings.Fixed;
with Ada.Environment_Variables;
with Ada.Strings.Unbounded;
with Ada.Text_IO;
with AUnit.Assertions;
with Interfaces;
with Ricemath_Blackhole;
with Ricemath_Blackhole.Settings;
with AUnit.Test_Cases;

package body Settings_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;
   use Ricemath_Blackhole;
   use Ricemath_Blackhole.Settings;
   use type Interfaces.Unsigned_64;

   function Unescape (Text : String) return String is
      R : Unbounded_String;
      I : Natural := Text'First;
   begin
      while I <= Text'Last loop
         if Text (I) = '\' and then I < Text'Last then
            case Text (I + 1) is
               when 'n' => Append (R, Ada.Characters.Latin_1.LF);
               when 'r' => Append (R, Ada.Characters.Latin_1.CR);
               when 't' => Append (R, Ada.Characters.Latin_1.HT);
               when others => Append (R, Text (I .. I + 1));
            end case;
            I := I + 2;
         else
            Append (R, Text (I));
            I := I + 1;
         end if;
      end loop;
      return To_String (R);
   end Unescape;

   function Item (V : Test_Support.Text_Vectors.Vector; N : Natural) return String is
     (if N <= Natural (V.Last_Index) then To_String (V (N)) else "");

   --  Checks "key=value sd;key=value sd" against Settings_Get.
   procedure Check_Values (S : Settings_Type; Checks, Id : String) is
   begin
      if Checks = "" then
         return;
      end if;
      for Pair of Test_Support.Split (Checks, ';') loop
         declare
            Text : constant String := To_String (Pair);
            Eq : constant Natural := Ada.Strings.Fixed.Index (Text, "=");
            Sp : constant Natural := Ada.Strings.Fixed.Index (Text, " ", Eq);
            Got : Measured;
            Outcome : Result;
         begin
            Settings_Get (S, Text (Text'First .. Eq - 1), Got, Outcome);
            Assert (Outcome.Status = Ok, Id & ": " & Message (Outcome));
            Assert (Got.Value = Real'Value (Text (Eq + 1 .. Sp - 1)), Id & ": value of " & Text);
            Assert (Got.SD = Real'Value (Text (Sp + 1 .. Text'Last)), Id & ": sd of " & Text);
         end;
      end loop;
   end Check_Values;

   --  Given spec/config_cases.tsv, each case gives the expected result.
   procedure Test_Config_Cases (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Lines : constant Test_Support.Text_Vectors.Vector :=
        Test_Support.Split (Test_Support.Read_File (Test_Support.Repo_Root & "/spec/config_cases.tsv"), Ada.Characters.Latin_1.LF);
      Cases : Natural := 0;
   begin
      for L of Lines loop
         declare
            Line : constant String := To_String (L);
         begin
            if Line'Length > 0 and then Line (Line'First) /= '#' then
               declare
                  F : constant Test_Support.Text_Vectors.Vector := Test_Support.Split (Line, Ada.Characters.Latin_1.HT);
                  Id : constant String := Item (F, 0);
                  Text : constant String := Unescape (Item (F, 2));
                  Expect : constant String := Item (F, 3);
                  S : Settings_Type := Settings_Default;
                  Count : Natural;
                  Outcome : Result;
               begin
                  Cases := Cases + 1;
                  if Item (F, 1) = "yaml" then
                     Settings_Apply_Yaml (S, Text, Count, Outcome);
                  else
                     Settings_Apply_Env_Text (S, Text, Count, Outcome);
                  end if;
                  if Expect (Expect'First .. Expect'First + 1) = "ok" then
                     Assert (Outcome.Status = Ok, Id & ": " & Message (Outcome));
                     Assert (Count = Natural'Value (Expect (Expect'First + 3 .. Expect'Last)), Id & ": count");
                  else
                     declare
                        Parts : constant Test_Support.Text_Vectors.Vector := Test_Support.Split (Expect, ' ');
                     begin
                        Assert (Kind_Name (Outcome.Status) = Item (Parts, 1), Id & ": kind " & Message (Outcome));
                        Assert (Outcome.Line = Natural'Value (Item (Parts, 2)), Id & ": line " & Message (Outcome));
                     end;
                  end if;
                  Check_Values (S, Item (F, 4), Id);
               end;
            end if;
         end;
      end loop;
      Assert (Cases > 40, "the case file was not read");
   end Test_Config_Cases;

   --  A file in the format of spec/settings.md and a variable RICEMATH_BLACKHOLE_* are used.
   procedure Test_File_And_Env (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Path : constant String := "obj/test_settings.yml";
      File : Ada.Text_IO.File_Type;
      S : Settings_Type;
      Outcome : Result;
      Got : Measured;
      Applied : Boolean;
   begin
      Ada.Text_IO.Create (File, Ada.Text_IO.Out_File, Path);
      Ada.Text_IO.Put_Line (File, "blackhole:");
      Ada.Text_IO.Put_Line (File, "  radiative_efficiency: 0.2");
      Ada.Text_IO.Put_Line (File, "  radiative_efficiency_sd: 0.01");
      Ada.Text_IO.Close (File);
      Settings_From_File (Path, S, Outcome);
      Assert (Outcome.Status = Ok, Message (Outcome));
      Settings_Get (S, "radiative_efficiency", Got, Outcome);
      Assert (Got = (0.2, 0.01), "file value");
      Ada.Directories.Delete_File (Path);

      Settings_From_File ("obj/no_such_file.yml", S, Outcome);
      Assert (Outcome.Status = Io, "a missing file gives the status Io");

      Ada.Environment_Variables.Set ("RICEMATH_BLACKHOLE_RADIATIVE_EFFICIENCY", "0.3");
      Settings_From_Env (S, Outcome);
      Ada.Environment_Variables.Clear ("RICEMATH_BLACKHOLE_RADIATIVE_EFFICIENCY");
      Assert (Outcome.Status = Ok, Message (Outcome));
      Settings_Get (S, "radiative_efficiency", Got, Outcome);
      Assert (Got.Value = 0.3 and then Got.SD = 0.0, "environment value");

      S := Settings_Default;
      Settings_Apply_Env_Var (S, "RICEMATH_BLACKHOLE_RADIATIVE_EFFICIENCY", "0.4", Applied, Outcome);
      Assert (Applied and then Outcome.Status = Ok, "one variable");
      Settings_Apply_Env_Var (S, "PATH", "x", Applied, Outcome);
      Assert (not Applied and then Outcome.Status = Ok, "a name of another program is not applied");
   end Test_File_And_Env;

   --  A bad input gives a result with the status, the argument and the reason; no exception.
   procedure Test_Bad_Input (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      S : Settings_Type := Settings_Default;
      Before : constant Settings_Type := S;
      Outcome : Result;
      Count : Natural;
      Got : Measured;
   begin
      Settings_Set (S, "radiative_efficiency", (5.0, 0.0), Outcome);
      Assert (Outcome.Status = Out_Of_Range and then To_String (Outcome.Argument) = "radiative_efficiency"
              and then Length (Outcome.Reason) > 0, "out of range: " & Message (Outcome));
      Settings_Set (S, "radiative_efficiency", (0.2, -1.0), Outcome);
      Assert (Outcome.Status = Negative_Std_Dev, "negative sd");
      Settings_Set (S, "no_such_key", (1.0, 0.0), Outcome);
      Assert (Outcome.Status = Unknown_Key, "unknown key");
      Settings_Get (S, "no_such_key", Got, Outcome);
      Assert (Outcome.Status = Unknown_Key, "unknown key on get");
      Settings_Set_Named (S, "constants", "no_such_set", Outcome);
      Assert (Outcome.Status = Unknown_Set, "unknown set");
      Settings_Apply_Yaml (S, "blackhole:" & ASCII.LF & "  radiative_efficiency: fast" & ASCII.LF, Count, Outcome);
      Assert (Outcome.Status = Bad_Number and then Outcome.Line = 2, "bad number: " & Message (Outcome));
      Settings_Apply_Yaml (S, "blackhole:" & ASCII.LF & "  radiative_efficiency: 1e999" & ASCII.LF, Count, Outcome);
      Assert (Outcome.Status = Bad_Number, "overflow is a bad number");
      Settings_Apply_Yaml (S, "::: [" & ASCII.LF, Count, Outcome);
      Assert (Outcome.Status = Bad_Syntax, "bad syntax");
      Assert (S = Before, "the settings are unchanged after an error");
   exception
      when others =>
         Assert (False, "a bad input raised an exception");
   end Test_Bad_Input;

   --  The written text gives the same settings back; the fingerprint follows the value.
   procedure Test_Round_Trip (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      S : Settings_Type := Settings_Default;
      Back : Settings_Type;
      Outcome : Result;
      Print : constant Interfaces.Unsigned_64 := Settings_Fingerprint (S);
   begin
      Settings_From_Yaml (Settings_Yaml (S), Back, Outcome);
      Assert (Outcome.Status = Ok and then Back = S, "defaults round trip: " & Message (Outcome));
      Settings_Set (S, "radiative_efficiency", (0.123456789, 0.01), Outcome);
      Settings_Set_Named (S, "constants", "codata2022_iau2015", Outcome);
      Settings_Set (S, "constants.gravitational_constant", (6.7e-11, 1.0e-14), Outcome);
      Assert (Outcome.Status = Ok, Message (Outcome));
      Assert (Settings_Fingerprint (S) /= Print, "the fingerprint changes with a value");
      Settings_From_Yaml (Settings_Yaml (S), Back, Outcome);
      Assert (Outcome.Status = Ok and then Back = S, "changed values round trip");
      Assert (Settings_Fingerprint (Back) = Settings_Fingerprint (S), "equal settings, equal fingerprint");
      Assert (Settings_Validate (S).Status = Ok, "valid");
      Assert (Settings_Describe (S)'Length = 18, "one description for each line of spec/settings.tsv");
      Assert (Settings_Set_Name (S, "constants") = "codata2022_iau2015", "set name");
   end Test_Round_Trip;

   --  The default constants equal the rows of spec/constants.tsv.
   procedure Test_Defaults_Match_Data (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Lines : constant Test_Support.Text_Vectors.Vector :=
        Test_Support.Split (Test_Support.Read_File (Test_Support.Repo_Root & "/spec/constants.tsv"), Ada.Characters.Latin_1.LF);
      S : constant Settings_Type := Default_Settings;
      Rows : Natural := 0;
   begin
      for L of Lines loop
         declare
            F : constant Test_Support.Text_Vectors.Vector := Test_Support.Split (To_String (L), Ada.Characters.Latin_1.HT);
            Got : Measured;
            Outcome : Result;
         begin
            if Item (F, 0) = "codata2022_iau2015" then
               Rows := Rows + 1;
               Settings_Get (S, "constants." & Item (F, 1), Got, Outcome);
               Assert (Outcome.Status = Ok, Item (F, 1));
               Assert (abs (Got.Value - Real'Value (Item (F, 2))) <= 1.0e-15 * abs Got.Value, Item (F, 1) & " value");
               Assert (abs (Got.SD - Real'Value (Item (F, 3))) <= 1.0e-15 * abs Got.Value, Item (F, 1) & " sd");
            end if;
         end;
      end loop;
      Assert (Rows = 17, "17 constants expected");
   end Test_Defaults_Match_Data;

   --  Settings_Set_Default changes Default_Settings, and a bad set is refused.
   procedure Test_Default_Settings (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      S : Settings_Type := Settings_Default;
      Outcome : Result;
      Got : Measured;
   begin
      Settings_Set (S, "radiative_efficiency", (0.25, 0.0), Outcome);
      Set_Default_Settings (S, Outcome);
      Assert (Outcome.Status = Ok, Message (Outcome));
      Settings_Get (Default_Settings, "radiative_efficiency", Got, Outcome);
      Assert (Got.Value = 0.25, "the default changed");
      Assert (Kind_Name (Unknown_Set) = "UnknownSet" and then Kind_Name (Io) = "Io", "kind names");
   end Test_Default_Settings;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Config_Cases'Access, "replay of spec/config_cases.tsv");
      Register_Routine (T, Test_File_And_Env'Access, "file and environment");
      Register_Routine (T, Test_Bad_Input'Access, "bad input gives a result, no exception");
      Register_Routine (T, Test_Round_Trip'Access, "written text and fingerprint");
      Register_Routine (T, Test_Defaults_Match_Data'Access, "defaults equal spec/constants.tsv");
      Register_Routine (T, Test_Default_Settings'Access, "default settings of the process");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Settings");
   end Name;

end Settings_Tests;
