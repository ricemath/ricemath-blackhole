with Ada.Strings.Unbounded;
with AUnit.Assertions;
with Ricemath_Blackhole;          use Ricemath_Blackhole;
with Ricemath_Blackhole.Accretion; use Ricemath_Blackhole.Accretion;
with Ricemath_Blackhole.Settings;  use Ricemath_Blackhole.Settings;
with AUnit.Test_Cases;

package body Accretion_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;

   Data_Path : constant String := Test_Support.Repo_Root & "/tests/data/accretion.tsv";

   Big : Real := Real'Last;  --  a variable, so that the products below are not static
   pragma Export (C, Big, "accretion_tests_big");

   function Num (Text : String) return Real is
     (if Text = "inf" then Big * 2.0 elsif Text = "-inf" then -Big * 2.0 else Real'Value (Text));

   function Close (Got, Want, Rel : Real) return Boolean is (Got = Want or else abs (Got - Want) <= Rel * abs Want);

   type Reals is array (1 .. 4) of Real;

   function Run (Name : String; S : Settings_Type; X : Reals) return Real_Result is
   begin
      if Name = "eddington_luminosity_erg_s" then
         return Accretion_Eddington_Luminosity_Erg_S_With (S, X (1));
      elsif Name = "eddington_accretion_rate_msun_yr" then
         return Accretion_Eddington_Accretion_Rate_Msun_Yr_With (S, X (1));
      elsif Name = "thin_disc_flux" then
         return Accretion_Thin_Disc_Flux_With (S, X (1), X (2), X (3), X (4));
      elsif Name = "thin_disc_temperature" then
         return Accretion_Thin_Disc_Temperature_With (S, X (1), X (2), X (3), X (4));
      elsif Name = "disc_viscous_time_yr" then
         return Accretion_Disc_Viscous_Time_Yr_With (S, X (1), X (2), X (3), X (4));
      elsif Name = "toomre_q_gas" then
         return Accretion_Toomre_Q_Gas_With (S, X (1), X (2), X (3));
      elsif Name = "bondi_radius" then
         return Accretion_Bondi_Radius_With (S, X (1), X (2));
      elsif Name = "bondi_eigenvalue" then
         return Accretion_Bondi_Eigenvalue (X (1));
      elsif Name = "bondi_accretion_rate_msun_yr" then
         return Accretion_Bondi_Accretion_Rate_Msun_Yr_With (S, X (1), X (2), X (3), X (4));
      elsif Name = "bondi_hoyle_lyttleton_rate_msun_yr" then
         return Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr_With (S, X (1), X (2), X (3), X (4));
      end if;
      return (Value => 0.0, Outcome => Failure (Unknown_Key, Name, "unknown function"));
   end Run;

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
            C : constant Test_Support.Text_Vectors.Vector := Test_Support.Split (Line, Character'Val (9));
            X : Reals := [others => 0.0];
         begin
            if Line'Length > 0 then
               for K in 1 .. 4 loop
                  if Length (C (K)) > 0 then
                     X (K) := Num (To_String (C (K)));
                  end if;
               end loop;
               declare
                  Name : constant String := To_String (C (0));
                  Want : constant Real := Num (To_String (C (5)));
                  R : constant Real_Result := Run (Name, Default_Settings, X);
               begin
                  Assert (Is_Ok (R.Outcome), Line & ": " & Message (R.Outcome));
                  Assert (Close (R.Value, Want, 1.0e-11), Line & ": value" & R.Value'Image);
                  Rows := Rows + 1;
               end;
            end if;
         end;
      end loop;
      Assert (Rows > 300, "the data has more than 300 rows");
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
      Expect (Accretion_Eddington_Luminosity_Erg_S (0.0), "mass_msun");
      Expect (Accretion_Eddington_Accretion_Rate_Msun_Yr (-1.0), "mass_msun");
      Expect (Accretion_Thin_Disc_Flux (10.0, -1.0, 10.0, 6.0), "accretion_rate_msun_yr");
      Expect (Accretion_Thin_Disc_Flux (10.0, 1.0, 5.0, 6.0), "radius_rg");
      Expect (Accretion_Thin_Disc_Temperature (10.0, 1.0, 10.0, 0.5), "inner_radius_rg");
      Expect (Accretion_Disc_Viscous_Time_Yr (10.0, 100.0, 1.5, 0.1), "viscosity_alpha");
      Expect (Accretion_Toomre_Q_Gas (1.0e4, 0.0, 1.0e3), "epicyclic_frequency");
      Expect (Accretion_Bondi_Radius (1.0e6, 0.0), "sound_speed");
      Expect (Accretion_Bondi_Eigenvalue (1.7), "adiabatic_index");
      Expect (Accretion_Bondi_Accretion_Rate_Msun_Yr (1.0e6, 0.0, 1.0e5, 1.2), "density");
      Expect (Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr (1.0e6, 1.0e-20, 1.0e5, -1.0), "relative_speed");
   end Test_Invalid;

   --  Given a changed setting, when the _With form runs, then it follows the setting; a bad setting is named.
   procedure Test_Settings (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      S : Settings_Type := Settings_Default;
      O : Result;
      Base : constant Real_Result := Accretion_Eddington_Luminosity_Erg_S_With (S, 1.0);
   begin
      Settings_Set (S, "electron_mean_molecular_weight", (Value => 2.0, SD => 0.0), O);
      Assert (Is_Ok (O), "set mu_e");
      Assert (Close (Accretion_Eddington_Luminosity_Erg_S_With (S, 1.0).Value, 2.0 * Base.Value, 1.0e-12),
              "mu_e doubles the luminosity");
      Settings_Set (S, "bondi_hoyle_factor", (Value => 2.0, SD => 0.0), O);
      Assert (Close (Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr_With (S, 1.0e6, 1.0e-20, 1.0e5, 0.0).Value * 2.0,
                     Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr_With
                       (Settings_Default, 1.0e6, 1.0e-20, 1.0e5, 0.0).Value, 1.0e-12),
              "factor 2 is half of factor 4");
      Settings_Set (S, "eddington_rate_efficiency", (Value => 2.0, SD => 0.0), O);
      Assert (not Is_Ok (O), "a bad efficiency is rejected by the settings, so a function never sees it");
   end Test_Settings;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Replay'Access, "accretion reference data replay");
      Register_Routine (T, Test_Invalid'Access, "accretion invalid inputs");
      Register_Routine (T, Test_Settings'Access, "accretion settings");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Accretion");
   end Name;

end Accretion_Tests;
