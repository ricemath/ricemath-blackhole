with Ada.Directories;
with Ada.Strings.Unbounded;
with AUnit.Assertions;
with Header_Coverage;
with AUnit.Test_Cases;

package body Coverage_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;

   Header_Path : constant String := Test_Support.Repo_Root & "/capi/include/ricemath_blackhole.h";

   function Specs_Text return String is
      Search : Ada.Directories.Search_Type;
      Item : Ada.Directories.Directory_Entry_Type;
      Text : Unbounded_String;
   begin
      Ada.Directories.Start_Search (Search, "src", "*.ads");
      while Ada.Directories.More_Entries (Search) loop
         Ada.Directories.Get_Next_Entry (Search, Item);
         Append (Text, Test_Support.Read_File (Ada.Directories.Full_Name (Item)));
      end loop;
      Ada.Directories.End_Search (Search);
      return To_String (Text);
   end Specs_Text;

   function Missing_Text (R : Header_Coverage.Report) return String is
      Text : Unbounded_String;
   begin
      for N of R.Missing loop
         Append (Text, " " & To_String (N));
      end loop;
      return To_String (Text);
   end Missing_Text;

   --  Given each function of the C header, each has an Ada subprogram or a reason in ada/README.md.
   procedure Test_Real_Header (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      R : constant Header_Coverage.Report :=
        Header_Coverage.Check
          (Test_Support.Read_File (Header_Path), Specs_Text, Test_Support.Read_File ("README.md"));
   begin
      Assert (R.Found > 0, "no function name found in the header");
      Assert (Header_Coverage.Passed (R), "no Ada function and no reason for:" & Missing_Text (R));
   end Test_Real_Header;

   Header : constant String :=
     "int32_t rm_blackhole_kerr_one(double x);" & ASCII.LF & "int32_t rm_blackhole_kerr_two_u(double x);" & ASCII.LF;
   Specs : constant String := "function Kerr_One (X : Real) return Real;";

   --  Given an ada/ without one function, the check fails and names the function.
   procedure Test_Missing_Function (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      R : constant Header_Coverage.Report := Header_Coverage.Check (Header, Specs, "");
   begin
      Assert (R.Found = 2, "two names expected");
      Assert (not Header_Coverage.Passed (R), "the check must fail");
      Assert (Missing_Text (R) = " kerr_two_u", "the check must name kerr_two_u, got:" & Missing_Text (R));
   end Test_Missing_Function;

   --  Given a header with no function names, the check fails and does not pass with zero names.
   procedure Test_Empty_Header (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      R : constant Header_Coverage.Report := Header_Coverage.Check ("typedef int x;", Specs, "");
   begin
      Assert (R.Found = 0, "no name expected");
      Assert (not Header_Coverage.Passed (R), "zero names must fail");
   end Test_Empty_Header;

   --  A reason makes a name pass; "not written yet" is not a reason.
   procedure Test_Reasons (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      Good : constant String := "- `kerr_two_u`: the module task that follows covers the forms with uncertainty";
      Weak : constant String := "- `kerr_two_u`: not written yet";
   begin
      Assert (Header_Coverage.Passed (Header_Coverage.Check (Header, Specs, Good)), "a reason must pass");
      Assert (not Header_Coverage.Passed (Header_Coverage.Check (Header, Specs, Weak)), "'not written yet' must fail");
      Assert (not Header_Coverage.Good_Reason ("later, maybe, TODO soon please"), "todo is not a reason");
   end Test_Reasons;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Real_Header'Access, "header coverage of ada/");
      Register_Routine (T, Test_Missing_Function'Access, "a missing function is named");
      Register_Routine (T, Test_Empty_Header'Access, "a header without names fails");
      Register_Routine (T, Test_Reasons'Access, "reasons are checked");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Coverage of the C header");
   end Name;

end Coverage_Tests;
