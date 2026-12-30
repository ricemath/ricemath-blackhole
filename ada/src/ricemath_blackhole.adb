with Ada.Strings.Fixed;

package body Ricemath_Blackhole is

   use Ada.Strings.Unbounded;

   function Failure
     (Status : Status_Kind; Argument : String; Reason : String; Line : Natural := 0) return Result is
     (Status => Status, Argument => To_Unbounded_String (Argument),
      Reason => To_Unbounded_String (Reason), Line => Line);

   function Kind_Name (Status : Status_Kind) return String is
      Words  : constant String := Status_Kind'Image (Status);
      Out_Text : String (1 .. Words'Length);
      Last   : Natural := 0;
      Upper  : Boolean := True;
   begin
      for C of Words loop
         if C = '_' then
            Upper := True;
         else
            Last := Last + 1;
            if Upper then
               Out_Text (Last) := C;
               Upper := False;
            elsif C in 'A' .. 'Z' then
               Out_Text (Last) := Character'Val (Character'Pos (C) + 32);
            else
               Out_Text (Last) := C;
            end if;
         end if;
      end loop;
      return Out_Text (1 .. Last);
   end Kind_Name;

   function Message (R : Result) return String is
      Text : constant String :=
        Kind_Name (R.Status) & ": " & To_String (R.Reason)
        & (if Length (R.Argument) > 0 then " (" & To_String (R.Argument) & ")" else "");
   begin
      if R.Line > 0 then
         return "line " & Ada.Strings.Fixed.Trim (Natural'Image (R.Line), Ada.Strings.Left) & ": " & Text;
      end if;
      return Text;
   end Message;

end Ricemath_Blackhole;
