with Ada.Strings.Unbounded;
with Interfaces;
with Ricemath_Blackhole.Settings_Data;

--  Settings: the cited constants, choices and calibration sets (spec/settings.md). A function that
--  uses a constant of a paper takes an optional argument `Settings : Settings_Type := Default_Settings`.
--  Each call that can fail gives a Result and raises no exception for a bad input.
package Ricemath_Blackhole.Settings is

   --  A value and its standard deviation (0 for an exact number).
   type Measured is record
      Value : Real := 0.0;
      SD    : Real := 0.0;
   end record;

   type Settings_Type is private;

   type Description is record
      Key, Unit, Citation, Locator, Text : Ada.Strings.Unbounded.Unbounded_String;
      Value, SD : Real := 0.0;  --  both 0.0 for a set field
      Set       : Ada.Strings.Unbounded.Unbounded_String;  --  the key of the selected set; empty for a value
      Is_Set    : Boolean := False;
   end record;
   type Description_Array is array (Positive range <>) of Description;

   function Settings_Default return Settings_Type;
   --  The built-in defaults of spec/settings.tsv.

   procedure Settings_Get
     (S : Settings_Type; Key : String; Value : out Measured; Outcome : out Result);
   --  The key "name_sd" gives the standard deviation of "name" as Value.

   procedure Settings_Set
     (S : in out Settings_Type; Key : String; Value : Measured; Outcome : out Result);
   --  The key "name_sd" changes the standard deviation (Value.Value). S is unchanged on an error.

   procedure Settings_Set_Named
     (S : in out Settings_Type; Key : String; Set_Key : String; Outcome : out Result);

   procedure Settings_Apply_Yaml
     (S : in out Settings_Type; Text : String; Count : out Natural; Outcome : out Result);
   procedure Settings_Apply_Env_Text
     (S : in out Settings_Type; Text : String; Count : out Natural; Outcome : out Result);
   procedure Settings_Apply_Env_Var
     (S : in out Settings_Type; Name, Value : String; Applied : out Boolean; Outcome : out Result);

   procedure Settings_From_Yaml (Text : String; S : out Settings_Type; Outcome : out Result);
   procedure Settings_From_File (Path : String; S : out Settings_Type; Outcome : out Result);
   procedure Settings_From_Env (S : out Settings_Type; Outcome : out Result);
   --  The built-in defaults, then the variables RICEMATH_BLACKHOLE_*.
   procedure Settings_From_Config (S : out Settings_Type; Outcome : out Result);
   --  The order of spec/settings.md section 4: defaults, the file that RICEMATH_CONFIG names, the variables.

   function Settings_Yaml (S : Settings_Type) return String;
   function Settings_Fingerprint (S : Settings_Type) return Interfaces.Unsigned_64;
   function Settings_Validate (S : Settings_Type) return Result;
   function Settings_Describe (S : Settings_Type) return Description_Array;
   function Settings_Set_Name (S : Settings_Type; Key : String) return String;
   --  The key of the named set of a set field; empty for an unknown field.

   function Default_Settings return Settings_Type;
   --  The settings of a call that gets none: Settings_From_Config, read once, unless
   --  Set_Default_Settings changed them. A bad config gives the built-in defaults.
   function Default_Settings_Result return Result;
   --  The error of the first read of the config, or Success.
   procedure Set_Default_Settings (S : Settings_Type; Outcome : out Result);

private
   use Ricemath_Blackhole.Settings_Data;

   type Value_Array is array (0 .. Num_Slots - 1) of Measured;
   type Set_Array is array (0 .. Num_Fields - 1) of Natural;  --  index into Set_Keys

   type Settings_Type is record
      Vals : Value_Array;
      Sets : Set_Array;
   end record;

end Ricemath_Blackhole.Settings;
