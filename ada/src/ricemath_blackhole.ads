with Ada.Strings.Unbounded;

--  Ada port of the ricemath blackhole library: formulas of black hole theory with cited, settable
--  constants. Settings follow spec/settings.md. No function raises an exception for a bad input:
--  it gives a Result with the status, the argument and the reason.
package Ricemath_Blackhole is

   --  The real type of a function that has one number type. A function over more than one
   --  number type is a generic package over the real type; the machine epsilon is then
   --  Real'Model_Epsilon, never Real'Epsilon.
   subtype Real is Long_Float;

   Env_Prefix : constant String := "RICEMATH_BLACKHOLE_";

   --  The kinds are the kinds of the Python, WebAssembly, R and Go packages.
   type Status_Kind is
     (Ok, Bad_Argument, Out_Of_Range, Not_Finite, Bad_Std_Dev, Bad_Correlation, Unavailable,
      Unknown_Key, Unknown_Set, Bad_Number, Negative_Std_Dev, Bad_Syntax, Too_Deep,
      Duplicate_Key, Duplicate_Section, Not_Supported, Io, Internal);

   --  The shared result record: a status, the argument and the reason. Line is the line of config
   --  text (first line is 1; 0 when there is no text).
   type Result is record
      Status   : Status_Kind := Ok;
      Argument : Ada.Strings.Unbounded.Unbounded_String;
      Reason   : Ada.Strings.Unbounded.Unbounded_String;
      Line     : Natural := 0;
   end record;

   --  The result of a function that gives one number: the number (0.0 after an error) and the outcome.
   type Real_Result is record
      Value   : Real := 0.0;
      Outcome : Result;
   end record;

   Success : constant Result := (others => <>);

   function Failure
     (Status : Status_Kind; Argument : String; Reason : String; Line : Natural := 0) return Result;

   function Is_Ok (R : Result) return Boolean is (R.Status = Ok);

   --  The kind as the text that the other languages use, for example "OutOfRange".
   function Kind_Name (Status : Status_Kind) return String;

   --  "line N: Kind: reason (argument)", without the line part when Line is 0.
   function Message (R : Result) return String;

end Ricemath_Blackhole;
