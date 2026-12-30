with AUnit.Reporter.Text;
with AUnit.Run;
with AUnit.Test_Suites;
with Ada.Command_Line;
with Accretion_Tests;
with Winds_Tests;
with Tde_Tests;
with Subgrid_Tests;
with Orbit_Tests;
with Remnant_Tests;
with Binary_Tests;
with Gw_Tests;
with Kerr_Tests;
with Coverage_Tests;
with Settings_Tests;

pragma Warnings (Off, "use of an anonymous access type allocator");

procedure Run_Tests is
   function Suite return AUnit.Test_Suites.Access_Test_Suite is
      S : constant AUnit.Test_Suites.Access_Test_Suite := new AUnit.Test_Suites.Test_Suite;
   begin
      S.Add_Test (new Settings_Tests.Test);
      S.Add_Test (new Accretion_Tests.Test);
      S.Add_Test (new Winds_Tests.Test);
      S.Add_Test (new Tde_Tests.Test);
      S.Add_Test (new Subgrid_Tests.Test);
      S.Add_Test (new Orbit_Tests.Test);
      S.Add_Test (new Remnant_Tests.Test);
      S.Add_Test (new Binary_Tests.Test);
      S.Add_Test (new Gw_Tests.Test);
      S.Add_Test (new Kerr_Tests.Test);
      S.Add_Test (new Coverage_Tests.Test);
      return S;
   end Suite;

   function Runner is new AUnit.Run.Test_Runner_With_Status (Suite);
   Reporter : AUnit.Reporter.Text.Text_Reporter;
   use type AUnit.Status;
begin
   if Runner (Reporter, (Global_Timer => False, Test_Case_Timer => False, Report_Successes => False, Filter => null)) /= AUnit.Success then
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
   end if;
end Run_Tests;
