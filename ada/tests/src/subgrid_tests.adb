with Ada.Strings.Unbounded;
with AUnit.Assertions;
with AUnit.Test_Cases;
with Ricemath_Blackhole;            use Ricemath_Blackhole;
with Ricemath_Blackhole.Accretion;  use Ricemath_Blackhole.Accretion;
with Ricemath_Blackhole.Subgrid;    use Ricemath_Blackhole.Subgrid;
with Ricemath_Blackhole.Settings;   use Ricemath_Blackhole.Settings;

package body Subgrid_Tests is

   use AUnit.Assertions;
   use Ada.Strings.Unbounded;

   --  The repository has no reference file for the module subgrid (tests/data has none), so the replay
   --  checks the relations of the formulas against the values of the module accretion and the settings.

   function Close (Got, Want, Rel : Real) return Boolean is (Got = Want or else abs (Got - Want) <= Rel * abs Want);

   function Setting_Value (Key : String) return Real is
      M : Measured;
      O : Result;
   begin
      Settings_Get (Settings_Default, Key, M, O);
      return M.Value;
   end Setting_Value;

   --  Given default settings, when the capped rate is called, then it is the smaller of boost times the
   --  Bondi-Hoyle rate and the Eddington rate.
   procedure Test_Replay (T : in out AUnit.Test_Cases.Test_Case'Class) is
      pragma Unreferenced (T);
      H : constant Real_Result := Accretion_Bondi_Hoyle_Lyttleton_Rate_Msun_Yr (1.0e6, 1.0e-20, 1.0e4, 1.0e4);
      E : constant Real_Result := Accretion_Eddington_Accretion_Rate_Msun_Yr (1.0e6);
      Low  : constant Real_Result := Subgrid_Capped_Bondi_Rate_Msun_Yr (1.0e6, 1.0e-20, 1.0e4, 1.0e4, 1.0);
      High : constant Real_Result := Subgrid_Capped_Bondi_Rate_Msun_Yr (1.0e6, 1.0e-20, 1.0e4, 1.0e4, 1.0e30);
      Er   : constant Real := Setting_Value ("thermal_feedback.radiative_efficiency");
      G    : constant Real_Result := Subgrid_Black_Hole_Growth_Rate_Msun_Yr (2.5);
      P1   : constant Real_Result := Subgrid_Thermal_Feedback_Power_Erg_S (1.0);
      P2   : constant Real_Result := Subgrid_Thermal_Feedback_Power_Erg_S (3.0);
      B    : constant Real_Result := Subgrid_Density_Boost_Factor (1.0e-30);
      R    : constant Real_Result := Subgrid_Rotation_Limited_Accretion_Factor (1.0, 1.0e3, 0.1);
      R2   : constant Real_Result := Subgrid_Rotation_Limited_Accretion_Factor (1.0, 2.0, 0.1);
   begin
      Assert (Is_Ok (H.Outcome) and Is_Ok (E.Outcome) and Is_Ok (Low.Outcome) and Is_Ok (High.Outcome), "ok");
      Assert (Close (Low.Value, Real'Min (H.Value, E.Value), 1.0e-14), "capped below");
      Assert (Close (High.Value, E.Value, 1.0e-14), "capped at the Eddington rate");
      Assert (Is_Ok (G.Outcome) and then Close (G.Value, (1.0 - Er) * 2.5, 1.0e-14), "growth rate");
      Assert (Is_Ok (P1.Outcome) and then Is_Ok (P2.Outcome) and then P1.Value > 0.0
              and then Close (P2.Value, 3.0 * P1.Value, 1.0e-14), "feedback power is linear in the rate");
      Assert (Is_Ok (B.Outcome) and then B.Value = 1.0, "no boost below the threshold");
      Assert (Is_Ok (R.Outcome) and then R.Value > 0.0 and then R.Value < 1.0, "rotation factor below 1");
      Assert (Is_Ok (R2.Outcome) and then R2.Value = 1.0, "rotation factor capped at 1");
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
      Expect (Subgrid_Capped_Bondi_Rate_Msun_Yr (1.0e6, 1.0e-20, 1.0e4, 1.0e4, 0.0), "boost_factor");
      Expect (Subgrid_Rotation_Limited_Accretion_Factor (1.0, 0.0, 0.1), "rotation_speed");
      Expect (Subgrid_Density_Boost_Factor (-1.0), "hydrogen_density_cm3");
      Expect (Subgrid_Thermal_Feedback_Power_Erg_S (-1.0), "accretion_rate_msun_yr");
      Expect (Subgrid_Black_Hole_Growth_Rate_Msun_Yr (-1.0), "accretion_rate_msun_yr");
   end Test_Invalid;

   overriding procedure Register_Tests (T : in out Test) is
      use AUnit.Test_Cases.Registration;
   begin
      Register_Routine (T, Test_Replay'Access, "subgrid formula relations");
      Register_Routine (T, Test_Invalid'Access, "subgrid invalid inputs");
   end Register_Tests;

   overriding function Name (T : Test) return AUnit.Message_String is
      pragma Unreferenced (T);
   begin
      return AUnit.Format ("Subgrid");
   end Name;

end Subgrid_Tests;
