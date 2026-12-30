with Ada.Numerics;
with Ada.Numerics.Long_Elementary_Functions;

package body Ricemath_Blackhole.Orbit is

   use Ada.Numerics.Long_Elementary_Functions;

   Pi : constant Real := Ada.Numerics.Pi;

   function Fail (Argument : String) return Real_Result is
     ((Value => 0.0, Outcome => Failure (Out_Of_Range, Argument, "outside the range")));

   function Finite (V : Real) return Boolean is (V = V and then abs V <= Real'Last);

   function Done (V : Real) return Real_Result is
     (if Finite (V) then (Value => V, Outcome => Success)
      else (Value => 0.0, Outcome => Failure (Not_Finite, "result", "the result is not finite")));

   function Positive (V : Real) return Boolean is (Finite (V) and then V > 0.0);

   function Get (S : Settings_Type; Key : String) return Real is
      M : Measured;
      O : Result;
   begin
      Settings_Get (S, Key, M, O);
      return M.Value;
   end Get;

   function Ecc_Ok (E : Real) return Boolean is (Finite (E) and then E >= 0.0 and then E < 1.0);
   function Inc_Ok (I : Real) return Boolean is (Finite (I) and then I >= 0.0 and then I <= Pi);

   function Q_Of (E, Ea : Real) return Real is
      S : constant Real := Sin (0.5 * Ea);
   begin
      return (1.0 - E) + 2.0 * E * S * S;
   end Q_Of;

   --  x - sin x without cancellation for small x (series), as in the Rust module.
   function X_Minus_Sin (X : Real) return Real is
   begin
      if abs X < 1.0 then
         declare
            X2   : constant Real := X * X;
            Term : Real := X * X2 / 6.0;
            Sum  : Real := 0.0;
            Kk   : Real;
         begin
            for K in 1 .. 14 loop
               Sum := Sum + Term;
               Kk := Real (2 * K);
               Term := Term * (-X2 / ((Kk + 2.0) * (Kk + 3.0)));
            end loop;
            return Sum;
         end;
      else
         return X - Sin (X);
      end if;
   end X_Minus_Sin;

   function Kepler_Lhs (E, Ea : Real) return Real is ((1.0 - E) * Ea + E * X_Minus_Sin (Ea));

   --  Solves the Kepler equation for 0 < x < pi by Newton steps kept inside a bracket.
   procedure Newton (X, E : Real; Ea_Out : out Real; Ok : out Boolean) is
      Eps  : constant Real := Real'Model_Epsilon;
      Lo   : Real := X;
      Hi   : Real := Real'Min (X + E, Pi);
      Ea   : Real := Hi;
      G, Nxt, Mid : Real;
   begin
      Ok := True;
      for Iter in 1 .. 100 loop
         G := Kepler_Lhs (E, Ea) - X;
         if G > 0.0 then
            Hi := Ea;
         elsif G < 0.0 then
            Lo := Ea;
         else
            Ea_Out := Ea;
            return;
         end if;
         if abs G <= 8.0 * Eps * X then
            Ea_Out := Ea;
            return;
         end if;
         Nxt := Ea - G / Q_Of (E, Ea);
         if not (Nxt > Lo and then Nxt < Hi) then
            Nxt := (Lo + Hi) / 2.0;
         end if;
         if abs (Nxt - Ea) <= Eps * abs Nxt then
            Ea_Out := Nxt;
            return;
         end if;
         Mid := (Lo + Hi) / 2.0;
         if Mid <= Lo or else Mid >= Hi then
            Ea_Out := Nxt;
            return;
         end if;
         Ea := Nxt;
      end loop;
      Ea_Out := Ea;
      Ok := False;
   end Newton;

   function Orbit_Eccentric_Anomaly_Rad (Mean_Anomaly_Rad, Eccentricity : Real) return Real_Result is
      Two_Pi : constant Real := 2.0 * Pi;
      N, R, X, Sol : Real;
      Neg, Ok : Boolean;
   begin
      if not Finite (Mean_Anomaly_Rad) then
         return Fail ("mean_anomaly_rad");
      elsif not Ecc_Ok (Eccentricity) then
         return Fail ("eccentricity");
      end if;
      N := Real'Rounding (Mean_Anomaly_Rad / Two_Pi);
      R := Mean_Anomaly_Rad - N * Two_Pi;
      Neg := R < 0.0;
      X := abs R;
      if X = 0.0 then
         Sol := 0.0;
      elsif X >= Pi then
         Sol := Pi;
      else
         Newton (X, Eccentricity, Sol, Ok);
         if not Ok then
            return (Value => 0.0,
                    Outcome => Failure (Not_Finite, "eccentric_anomaly_rad", "the solver did not converge"));
         end if;
      end if;
      return Done ((if Neg then -Sol else Sol) + N * Two_Pi);
   end Orbit_Eccentric_Anomaly_Rad;

   function True_Anomaly (E, Ea : Real) return Real is
      S  : constant Real := Sqrt ((1.0 - E) * (1.0 + E));
      B  : constant Real := E / (1.0 + S);
   begin
      return Ea + 2.0 * Arctan (B * Sin (Ea) / (1.0 - B * Cos (Ea)));
   end True_Anomaly;

   function Orbit_True_Anomaly_Rad (Eccentric_Anomaly_Rad, Eccentricity : Real) return Real_Result is
   begin
      if not Finite (Eccentric_Anomaly_Rad) then
         return Fail ("eccentric_anomaly_rad");
      elsif not Ecc_Ok (Eccentricity) then
         return Fail ("eccentricity");
      end if;
      return Done (True_Anomaly (Eccentricity, Eccentric_Anomaly_Rad));
   end Orbit_True_Anomaly_Rad;

   function Orbit_Orbital_Period_Yr_With
     (S : Settings_Type; Mass_Msun, Semi_Major_Axis_Au : Real) return Real_Result
   is
      A_M : Real;
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Positive (Semi_Major_Axis_Au) then
         return Fail ("semi_major_axis_au");
      end if;
      A_M := Semi_Major_Axis_Au * Get (S, "constants.astronomical_unit");
      return Done (2.0 * Pi * Sqrt (A_M * A_M * A_M / (Get (S, "constants.solar_mass_parameter") * Mass_Msun))
                   / Get (S, "constants.julian_year"));
   end Orbit_Orbital_Period_Yr_With;

   function Orbit_Orbital_Period_Yr (Mass_Msun, Semi_Major_Axis_Au : Real) return Real_Result is
     (Orbit_Orbital_Period_Yr_With (Default_Settings, Mass_Msun, Semi_Major_Axis_Au));

   type Triple is array (1 .. 3) of Real;

   --  North, east and line-of-sight offsets of the star, in the unit of the semi-major axis.
   function Position (A, E, I, Node, W, Ea : Real) return Triple is
      R  : constant Real := A * Q_Of (E, Ea);
      U  : constant Real := W + True_Anomaly (E, Ea);
      Su : constant Real := Sin (U);
      Cu : constant Real := Cos (U);
      Sn : constant Real := Sin (Node);
      Cn : constant Real := Cos (Node);
      Si : constant Real := Sin (I);
      Ci : constant Real := Cos (I);
   begin
      return [R * (Cn * Cu - Sn * Su * Ci), R * (Sn * Cu + Cn * Su * Ci), R * (Si * Su)];
   end Position;

   function Sky_Check
     (A, E, I, Node, W, Ea : Real) return Real_Result is
     (if not Positive (A) then Fail ("semi_major_axis_arcsec")
      elsif not Ecc_Ok (E) then Fail ("eccentricity")
      elsif not Inc_Ok (I) then Fail ("inclination_rad")
      elsif not Finite (Node) then Fail ("node_rad")
      elsif not Finite (W) then Fail ("pericentre_rad")
      elsif not Finite (Ea) then Fail ("eccentric_anomaly_rad")
      else (Value => 0.0, Outcome => Success));

   function Orbit_Sky_Offset_North_Arcsec
     (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result
   is
      C : constant Real_Result := Sky_Check (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad,
                                             Pericentre_Rad, Eccentric_Anomaly_Rad);
   begin
      if not Is_Ok (C.Outcome) then
         return C;
      end if;
      return Done (Position (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad, Pericentre_Rad,
                             Eccentric_Anomaly_Rad) (1));
   end Orbit_Sky_Offset_North_Arcsec;

   function Orbit_Sky_Offset_East_Arcsec
     (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result
   is
      C : constant Real_Result := Sky_Check (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad,
                                             Pericentre_Rad, Eccentric_Anomaly_Rad);
   begin
      if not Is_Ok (C.Outcome) then
         return C;
      end if;
      return Done (Position (Semi_Major_Axis_Arcsec, Eccentricity, Inclination_Rad, Node_Rad, Pericentre_Rad,
                             Eccentric_Anomaly_Rad) (2));
   end Orbit_Sky_Offset_East_Arcsec;

   function Orbit_Radial_Velocity_Km_S_With
     (S : Settings_Type;
      Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result
   is
      G, Scale, U : Real;
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Positive (Semi_Major_Axis_Au) then
         return Fail ("semi_major_axis_au");
      elsif not Ecc_Ok (Eccentricity) then
         return Fail ("eccentricity");
      elsif not Inc_Ok (Inclination_Rad) then
         return Fail ("inclination_rad");
      elsif not Finite (Pericentre_Rad) then
         return Fail ("pericentre_rad");
      elsif not Finite (Eccentric_Anomaly_Rad) then
         return Fail ("eccentric_anomaly_rad");
      end if;
      G := (1.0 - Eccentricity) * (1.0 + Eccentricity);
      Scale := Sqrt (Get (S, "constants.solar_mass_parameter") * Mass_Msun
                     / (Semi_Major_Axis_Au * Get (S, "constants.astronomical_unit") * G)) / 1000.0;
      U := Pericentre_Rad + True_Anomaly (Eccentricity, Eccentric_Anomaly_Rad);
      return Done (Sin (Inclination_Rad) * Scale * (Cos (U) + Eccentricity * Cos (Pericentre_Rad)));
   end Orbit_Radial_Velocity_Km_S_With;

   function Orbit_Radial_Velocity_Km_S
     (Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result is
     (Orbit_Radial_Velocity_Km_S_With
        (Default_Settings, Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad,
         Eccentric_Anomaly_Rad));

   function Orbit_Schwarzschild_Precession_Rad_With
     (S : Settings_Type; Mass_Msun, Semi_Major_Axis_Au, Eccentricity : Real) return Real_Result
   is
      C : constant Real := Get (S, "constants.speed_of_light");
      G : Real;
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Positive (Semi_Major_Axis_Au) then
         return Fail ("semi_major_axis_au");
      elsif not Ecc_Ok (Eccentricity) then
         return Fail ("eccentricity");
      end if;
      G := (1.0 - Eccentricity) * (1.0 + Eccentricity);
      return Done (6.0 * Pi * Get (S, "constants.solar_mass_parameter") * Mass_Msun
                   / (C * C * Get (S, "constants.astronomical_unit") * Semi_Major_Axis_Au * G));
   end Orbit_Schwarzschild_Precession_Rad_With;

   function Orbit_Schwarzschild_Precession_Rad (Mass_Msun, Semi_Major_Axis_Au, Eccentricity : Real) return Real_Result is
     (Orbit_Schwarzschild_Precession_Rad_With (Default_Settings, Mass_Msun, Semi_Major_Axis_Au, Eccentricity));

   function Orbit_Relativistic_Redshift_With
     (S : Settings_Type; Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Eccentric_Anomaly_Rad : Real)
      return Real_Result
   is
      C : constant Real := Get (S, "constants.speed_of_light");
      K : Real;
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Positive (Semi_Major_Axis_Au) then
         return Fail ("semi_major_axis_au");
      elsif not Ecc_Ok (Eccentricity) then
         return Fail ("eccentricity");
      elsif not Finite (Eccentric_Anomaly_Rad) then
         return Fail ("eccentric_anomaly_rad");
      end if;
      K := Get (S, "constants.solar_mass_parameter") * Mass_Msun
           / (C * C * Get (S, "constants.astronomical_unit") * Semi_Major_Axis_Au);
      return Done (K * (2.0 / Q_Of (Eccentricity, Eccentric_Anomaly_Rad) - 0.5));
   end Orbit_Relativistic_Redshift_With;

   function Orbit_Relativistic_Redshift
     (Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Eccentric_Anomaly_Rad : Real) return Real_Result is
     (Orbit_Relativistic_Redshift_With
        (Default_Settings, Mass_Msun, Semi_Major_Axis_Au, Eccentricity, Eccentric_Anomaly_Rad));

   function Orbit_Roemer_Delay_S_With
     (S : Settings_Type;
      Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result
   is
   begin
      if not Positive (Semi_Major_Axis_Au) then
         return Fail ("semi_major_axis_au");
      elsif not Ecc_Ok (Eccentricity) then
         return Fail ("eccentricity");
      elsif not Inc_Ok (Inclination_Rad) then
         return Fail ("inclination_rad");
      elsif not Finite (Pericentre_Rad) then
         return Fail ("pericentre_rad");
      elsif not Finite (Eccentric_Anomaly_Rad) then
         return Fail ("eccentric_anomaly_rad");
      end if;
      return Done (Position (Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, 0.0, Pericentre_Rad,
                             Eccentric_Anomaly_Rad) (3)
                   * (Get (S, "constants.astronomical_unit") / Get (S, "constants.speed_of_light")));
   end Orbit_Roemer_Delay_S_With;

   function Orbit_Roemer_Delay_S
     (Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result is
     (Orbit_Roemer_Delay_S_With
        (Default_Settings, Semi_Major_Axis_Au, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad));

   function Orbit_Shapiro_Delay_S_With
     (S : Settings_Type; Mass_Msun, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real)
      return Real_Result
   is
      C       : constant Real := Get (S, "constants.speed_of_light");
      Se, Ce, Sw, Cw, Si, Sq, T, Arg : Real;
   begin
      if not Positive (Mass_Msun) then
         return Fail ("mass_msun");
      elsif not Ecc_Ok (Eccentricity) then
         return Fail ("eccentricity");
      elsif not Inc_Ok (Inclination_Rad) then
         return Fail ("inclination_rad");
      elsif not Finite (Pericentre_Rad) then
         return Fail ("pericentre_rad");
      elsif not Finite (Eccentric_Anomaly_Rad) then
         return Fail ("eccentric_anomaly_rad");
      end if;
      Se := Sin (Eccentric_Anomaly_Rad);
      Ce := Cos (Eccentric_Anomaly_Rad);
      Sw := Sin (Pericentre_Rad);
      Cw := Cos (Pericentre_Rad);
      Si := Sin (Inclination_Rad);
      Sq := Sqrt ((1.0 - Eccentricity) * (1.0 + Eccentricity));
      T := Sq * Se * Cw + (Ce - Eccentricity) * Sw;
      Arg := Q_Of (Eccentricity, Eccentric_Anomaly_Rad) - Si * T;
      if Arg /= Arg or else Arg <= 0.0 then
         return (Value => 0.0, Outcome => Failure (Not_Finite, "result", "the result is not finite"));
      end if;
      return Done (-(2.0 * Get (S, "constants.solar_mass_parameter") * Mass_Msun / (C * C * C)) * Log (Arg));
   end Orbit_Shapiro_Delay_S_With;

   function Orbit_Shapiro_Delay_S
     (Mass_Msun, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad : Real) return Real_Result is
     (Orbit_Shapiro_Delay_S_With
        (Default_Settings, Mass_Msun, Eccentricity, Inclination_Rad, Pericentre_Rad, Eccentric_Anomaly_Rad));

end Ricemath_Blackhole.Orbit;
