with Ada.Characters.Latin_1;
with Ada.Containers.Indefinite_Ordered_Maps;
with Ada.Containers.Vectors;
with Ada.Environment_Variables;
with Ada.IO_Exceptions;
with Ada.Long_Float_Text_IO;
with Ada.Strings.Fixed;
with Ada.Strings.Maps;
with Ada.Text_IO;

package body Ricemath_Blackhole.Settings is

   use Ada.Strings.Unbounded;
   use type Interfaces.Unsigned_64;

   LF : constant Character := Ada.Characters.Latin_1.LF;
   HT : constant Character := Ada.Characters.Latin_1.HT;
   CR : constant Character := Ada.Characters.Latin_1.CR;
   Blanks : constant Ada.Strings.Maps.Character_Set := Ada.Strings.Maps.To_Set (' ' & HT);
   Max_Exact_Int : constant := 2 ** 53;

   --  Returns the text with bounds starting at 1.
   function Norm (S : String) return String is
      R : constant String (1 .. S'Length) := S;
   begin
      return R;
   end Norm;

   function Trim (S : String) return String is
     (Norm (Ada.Strings.Fixed.Trim (S, Blanks, Blanks)));

   function Starts_With (S, Prefix : String) return Boolean is
     (S'Length >= Prefix'Length and then S (S'First .. S'First + Prefix'Length - 1) = Prefix);

   function Lower (S : String) return String is
      R : String (1 .. S'Length) := S;
   begin
      for C of R loop
         if C in 'A' .. 'Z' then
            C := Character'Val (Character'Pos (C) + 32);
         end if;
      end loop;
      return R;
   end Lower;

   ---------------------------------------------------------------------------
   --  Numbers

   function Is_Digit (C : Character) return Boolean is (C in '0' .. '9');

   function Holds (R : Range_Type; V : Real) return Boolean is
     (V'Valid and then abs V <= Real'Last
      and then (V > R.Lo or else (not R.Lo_Ex and then V = R.Lo))
      and then (V < R.Hi or else (not R.Hi_Ex and then V = R.Hi)));

   function Std_Dev_Ok (V : Real) return Boolean is (V'Valid and then abs V <= Real'Last and then V >= 0.0);

   --  Reads decimal text, or a fraction "a/b" of two integers (b above 0, both within 2**53).
   pragma Annotate (Gnatcheck, Exempt_On, "Metrics_Cyclomatic_Complexity", "one flat scan of the number text, a split would change the order of the checks");
   procedure Parse_Number (Text : String; V : out Real; Good : out Boolean) is
      T : constant String := Norm (Text);
      Slash : constant Natural := Ada.Strings.Fixed.Index (T, "/");

      function All_Digits (S : String) return Boolean is
      begin
         if S'Length = 0 or else S'Length > 17 then
            return False;
         end if;
         return (for all C of S => Is_Digit (C));
      end All_Digits;
   begin
      V := 0.0;
      Good := False;
      if Slash > 0 then
         declare
            Num_Text : constant String := Norm (T (1 .. Slash - 1));
            Den_Text : constant String := Norm (T (Slash + 1 .. T'Last));
            Digits_From : Positive := 1;
            N, D : Long_Long_Integer;
         begin
            if Num_Text'Length > 0 and then Num_Text (1) in '-' | '+' then
               Digits_From := 2;
            end if;
            if not All_Digits (Num_Text (Digits_From .. Num_Text'Last)) or else not All_Digits (Den_Text) then
               return;
            end if;
            N := Long_Long_Integer'Value (Num_Text);
            D := Long_Long_Integer'Value (Den_Text);
            if D <= 0 or else D > Max_Exact_Int or else abs N > Max_Exact_Int then
               return;
            end if;
            V := Real (N) / Real (D);
            Good := True;
            return;
         end;
      end if;
      declare
         Pos : Positive := 1;
         Int_Part, Frac_Part, Exp_Part : Unbounded_String;
         Sign : Character := '+';
         Exp_Sign : Character := '+';
      begin
         if T'Length = 0 then
            return;
         end if;
         if T (1) in '+' | '-' then
            Sign := T (1);
            Pos := 2;
         end if;
         while Pos <= T'Last and then Is_Digit (T (Pos)) loop
            Append (Int_Part, T (Pos));
            Pos := Pos + 1;
         end loop;
         if Pos <= T'Last and then T (Pos) = '.' then
            Pos := Pos + 1;
            while Pos <= T'Last and then Is_Digit (T (Pos)) loop
               Append (Frac_Part, T (Pos));
               Pos := Pos + 1;
            end loop;
         end if;
         if Length (Int_Part) = 0 and then Length (Frac_Part) = 0 then
            return;
         end if;
         if Pos <= T'Last and then T (Pos) in 'e' | 'E' then
            Pos := Pos + 1;
            if Pos <= T'Last and then T (Pos) in '+' | '-' then
               Exp_Sign := T (Pos);
               Pos := Pos + 1;
            end if;
            if Pos > T'Last then
               return;
            end if;
            while Pos <= T'Last and then Is_Digit (T (Pos)) loop
               Append (Exp_Part, T (Pos));
               Pos := Pos + 1;
            end loop;
            if Length (Exp_Part) = 0 or else Length (Exp_Part) > 5 then
               return;
            end if;
         end if;
         if Pos <= T'Last then
            return;
         end if;
         if Length (Int_Part) = 0 then
            Int_Part := To_Unbounded_String ("0");
         end if;
         if Length (Frac_Part) = 0 then
            Frac_Part := To_Unbounded_String ("0");
         end if;
         declare
            Ada_Text : constant String :=
              Sign & To_String (Int_Part) & "." & To_String (Frac_Part)
              & (if Length (Exp_Part) > 0 then "E" & Exp_Sign & To_String (Exp_Part) else "");
         begin
            V := Real'Value (Ada_Text);
            Good := V'Valid and then abs V <= Real'Last;
         exception
            when Constraint_Error =>
               V := 0.0;
               Good := False;
         end;
      end;
   end Parse_Number;
   pragma Annotate (Gnatcheck, Exempt_Off, "Metrics_Cyclomatic_Complexity");

   --  The shortest text of an exact decimal form (no exponent) that gives V back.
   function Format_Number (V : Real) return String is
      Buffer : String (1 .. 40);
   begin
      if V = 0.0 then
         return "0";
      end if;
      for Aft in 1 .. 16 loop
         Ada.Long_Float_Text_IO.Put (Buffer, V, Aft => Aft, Exp => 3);
         declare
            T : constant String := Trim (Buffer);
            Negative : constant Boolean := T (1) = '-';
            Start : constant Positive := (if Negative then 2 else 1);
            E_Pos : constant Natural := Ada.Strings.Fixed.Index (T, "E");
            Mantissa : constant String := T (Start .. E_Pos - 1);
            Digits_Text : Unbounded_String;
            Exponent : constant Integer := Integer'Value (T (E_Pos + 1 .. T'Last));
         begin
            if Real'Value (T) = V then
               for C of Mantissa loop
                  if C /= '.' then
                     Append (Digits_Text, C);
                  end if;
               end loop;
               while Length (Digits_Text) > 1 and then Element (Digits_Text, Length (Digits_Text)) = '0' loop
                  Delete (Digits_Text, Length (Digits_Text), Length (Digits_Text));
               end loop;
               declare
                  D : constant String := To_String (Digits_Text);
                  Plain : constant String :=
                    (if Exponent >= 0 then
                       (if D'Length <= Exponent + 1 then D & (1 .. Exponent + 1 - D'Length => '0')
                        else D (1 .. Exponent + 1) & "." & D (Exponent + 2 .. D'Last))
                     else "0." & (1 .. -Exponent - 1 => '0') & D);
               begin
                  return (if Negative then "-" else "") & Plain;
               end;
            end if;
         end;
      end loop;
      return Trim (Real'Image (V));
   end Format_Number;

   ---------------------------------------------------------------------------
   --  Lookup

   function Slot_Of (Key : String) return Integer is
   begin
      for I in Slot_Keys'Range loop
         if Slot_Keys (I) = Key then
            return I;
         end if;
      end loop;
      return -1;
   end Slot_Of;

   function Field_Of (Key : String) return Integer is
   begin
      for I in Field_Keys'Range loop
         if Field_Keys (I) = Key then
            return I;
         end if;
      end loop;
      return -1;
   end Field_Of;

   function Set_Of (Key : String) return Integer is
   begin
      for I in Set_Keys'Range loop
         if Set_Keys (I) = Key then
            return I;
         end if;
      end loop;
      return -1;
   end Set_Of;

   --  Finds a key or "name_sd" of a key.
   procedure Lookup (Key : String; Slot : out Integer; SD_Only : out Boolean) is
   begin
      SD_Only := False;
      Slot := Slot_Of (Key);
      if Slot < 0 and then Key'Length > 3 and then Key (Key'Last - 2 .. Key'Last) = "_sd" then
         Slot := Slot_Of (Key (Key'First .. Key'Last - 3));
         SD_Only := Slot >= 0;
      end if;
   end Lookup;

   function Unknown_Key (Key : String) return Result is
     (Failure (Unknown_Key, Key, "unknown key"));

   ---------------------------------------------------------------------------
   --  Access by name

   function Settings_Default return Settings_Type is
      S : Settings_Type;
   begin
      for I in S.Vals'Range loop
         S.Vals (I) := (Slot_Defaults (I).Value, Slot_Defaults (I).SD);
      end loop;
      for F in S.Sets'Range loop
         S.Sets (F) := Natural (Set_Of (To_String (Field_Defaults (F))));
      end loop;
      return S;
   end Settings_Default;

   procedure Settings_Get
     (S : Settings_Type; Key : String; Value : out Measured; Outcome : out Result)
   is
      Slot : Integer;
      SD_Only : Boolean;
   begin
      Value := (0.0, 0.0);
      Lookup (Key, Slot, SD_Only);
      if Slot < 0 then
         Outcome := Unknown_Key (Key);
      elsif SD_Only then
         Value := (S.Vals (Slot).SD, 0.0);
         Outcome := Success;
      else
         Value := S.Vals (Slot);
         Outcome := Success;
      end if;
   end Settings_Get;

   procedure Settings_Set
     (S : in out Settings_Type; Key : String; Value : Measured; Outcome : out Result)
   is
      Slot : Integer;
      SD_Only : Boolean;
   begin
      Lookup (Key, Slot, SD_Only);
      if Slot < 0 then
         Outcome := Unknown_Key (Key);
         return;
      end if;
      declare
         SD : constant Real := (if SD_Only then Value.Value else Value.SD);
      begin
         if not Std_Dev_Ok (SD) then
            Outcome := Failure (Negative_Std_Dev, Key, "the standard deviation must be finite and not negative");
         elsif SD_Only then
            S.Vals (Slot).SD := SD;
            Outcome := Success;
         elsif not Holds (Slot_Ranges (Slot), Value.Value) then
            Outcome := Failure (Out_Of_Range, Key, "the value is outside its range");
         else
            S.Vals (Slot) := (Value.Value, SD);
            Outcome := Success;
         end if;
      end;
   end Settings_Set;

   procedure Settings_Set_Named
     (S : in out Settings_Type; Key : String; Set_Key : String; Outcome : out Result)
   is
      F : constant Integer := Field_Of (Key);
      N : constant Integer := Set_Of (Set_Key);
   begin
      if F < 0 then
         Outcome := Unknown_Key (Key);
      elsif N < 0 or else Set_Fields (N) /= F then
         Outcome := Failure (Unknown_Set, Key, "unknown set """ & Set_Key & """");
      else
         for I in S.Vals'Range loop
            if Slot_Fields (I) = F then
               for V of Named_Values loop
                  if V.Set = N and then V.Coefficient = Slot_Coefficients (I) then
                     S.Vals (I) := (V.Value, V.SD);
                  end if;
               end loop;
            end if;
         end loop;
         S.Sets (F) := N;
         Outcome := Success;
      end if;
   end Settings_Set_Named;

   function Settings_Set_Name (S : Settings_Type; Key : String) return String is
      F : constant Integer := Field_Of (Key);
   begin
      return (if F < 0 then "" else To_String (Set_Keys (S.Sets (F))));
   end Settings_Set_Name;

   function Settings_Validate (S : Settings_Type) return Result is
   begin
      for I in S.Vals'Range loop
         if not Holds (Slot_Ranges (I), S.Vals (I).Value) then
            return Failure (Out_Of_Range, To_String (Slot_Keys (I)), "the value is outside its range");
         elsif not Std_Dev_Ok (S.Vals (I).SD) then
            return Failure
              (Negative_Std_Dev, To_String (Slot_Keys (I)), "the standard deviation must be finite and not negative");
         end if;
      end loop;
      return Success;
   end Settings_Validate;

   ---------------------------------------------------------------------------
   --  Config text

   type Config_Entry is record
      Line  : Natural := 0;
      Key   : Unbounded_String;
      Value : Unbounded_String;
      Name  : Unbounded_String;  --  the variable name of an environment entry
   end record;
   package Entry_Vectors is new Ada.Containers.Vectors (Natural, Config_Entry);

   function Seen (Keys : Entry_Vectors.Vector; Key : String) return Boolean is
     (for some E of Keys => E.Key = Key);

   --  Removes the quotes of a value; Good is False for a quote that is not closed.
   procedure Unquote (V : String; Out_Text : out Unbounded_String; Good : out Boolean) is
      T : constant String := Norm (V);
   begin
      Good := True;
      Out_Text := To_Unbounded_String (T);
      if T'Length > 0 and then T (1) in ''' | '"' then
         if T'Length < 2 or else T (T'Last) /= T (1) then
            Good := False;
         else
            Out_Text := To_Unbounded_String (T (2 .. T'Last - 1));
         end if;
      end if;
   end Unquote;

   --  A comment starts with # at the start of the line or after a space, outside quotes.
   function Strip_Comment (Line : String) return String is
      L : constant String := Norm (Line);
      Quote : Character := Character'Val (0);
   begin
      for I in L'Range loop
         declare
            C : constant Character := L (I);
         begin
            if Quote /= Character'Val (0) then
               if C = Quote then
                  Quote := Character'Val (0);
               end if;
            elsif C in ''' | '"' and then (I = 1 or else L (I - 1) in ' ' | ':') then
               Quote := C;
            elsif C = '#' and then (I = 1 or else L (I - 1) in ' ' | HT) then
               return L (1 .. I - 1);
            end if;
         end;
      end loop;
      return L;
   end Strip_Comment;

   function Key_Char (C : Character) return Boolean is
     (C in 'a' .. 'z' | 'A' .. 'Z' | '0' .. '9' | '_' | '.' | '-');

   --  Cuts "key: value" at the first colon that ends the text or has a space after it.
   procedure Split_KV (Content : String; Key, Val : out Unbounded_String; Good : out Boolean) is
      C : constant String := Norm (Content);
   begin
      Key := Null_Unbounded_String;
      Val := Null_Unbounded_String;
      Good := False;
      for I in C'Range loop
         if C (I) = ':' and then (I = C'Last or else C (I + 1) in ' ' | HT) then
            Key := To_Unbounded_String (Trim (C (1 .. I - 1)));
            Val := To_Unbounded_String (Trim (C (I + 1 .. C'Last)));
            Good := Length (Key) > 0 and then (for all K of To_String (Key) => Key_Char (K));
            return;
         end if;
      end loop;
   end Split_KV;

   function Bad (Kind : Status_Kind; Argument, Reason : String; Line : Natural) return Result is
     (Failure (Kind, Argument, Reason, Line));

   --  Reads the subset of YAML of spec/settings.md section 3.1 and gives the lines of the section.
   pragma Annotate (Gnatcheck, Exempt_On, "Metrics_Cyclomatic_Complexity", "one pass over the lines of the YAML subset; a split would change the order of the checks");
   procedure Parse_Yaml (Text : String; Entries : out Entry_Vectors.Vector; Outcome : out Result) is
      T : constant String := Norm (Text);
      Start : Positive := 1;
      Number : Natural := 0;
      Indent1, Indent2, Pending, Pending_Indent : Natural := 0;
      Header : Unbounded_String;
      In_Section, Saw_Section, Started : Boolean := False;
      Done : Boolean := False;
   begin
      Entries.Clear;
      Outcome := Success;
      while not Done loop
         declare
            Stop : constant Natural := Ada.Strings.Fixed.Index (T, "" & LF, Start);
            Last : constant Natural := (if Stop = 0 then T'Last else Stop - 1);
            Raw : constant String := (if Last >= Start then Norm (T (Start .. Last)) else "");
            Raw_No_CR : constant String :=
              (if Raw'Length > 0 and then Raw (Raw'Last) = CR then Raw (1 .. Raw'Last - 1) else Raw);
            Body_Text : constant String := Strip_Comment (Raw_No_CR);
         begin
            Number := Number + 1;
            Done := Stop = 0;
            Start := Stop + 1;
            if Trim (Body_Text)'Length > 0 then
               declare
                  Indent : Natural := 0;
               begin
                  while Indent < Body_Text'Length and then Body_Text (Indent + 1) in ' ' | HT loop
                     Indent := Indent + 1;
                  end loop;
                  if Ada.Strings.Fixed.Index (Body_Text (1 .. Indent), "" & HT) > 0 then
                     Outcome := Bad (Bad_Syntax, "text", "a tab in the indentation", Number);
                     return;
                  end if;
                  declare
                     Content : constant String :=
                       Norm (Ada.Strings.Fixed.Trim (Body_Text (Indent + 1 .. Body_Text'Last), Ada.Strings.Maps.Null_Set, Blanks));
                     Key, Val : Unbounded_String;
                     Good : Boolean;
                     Level : Positive := 1;
                     Full : Unbounded_String;
                  begin
                     Once : loop
                     if Pending > 0 and then Indent <= Pending_Indent then
                        Outcome := Bad (Bad_Syntax, "text", "a key without a value", Pending);
                        return;
                     end if;
                     if Indent = 0 then
                        if Content = "---" and then not Started then
                           exit Once;
                        end if;
                        Started := True;
                        In_Section := False;
                        Header := Null_Unbounded_String;
                        Indent1 := 0;
                        Indent2 := 0;
                        Split_KV (Content, Key, Val, Good);
                        if not Good then
                           Outcome := Bad (Bad_Syntax, "text", "a line that is not key: value", Number);
                           return;
                        end if;
                        if Key /= "blackhole" then
                           exit Once;
                        end if;
                        if Saw_Section then
                           Outcome := Bad (Duplicate_Section, "blackhole", "the section appears two times", Number);
                           return;
                        end if;
                        if Length (Val) > 0 then
                           Outcome :=
                             Bad ((if Element (Val, 1) in '{' | '[' then Not_Supported else Bad_Syntax),
                                  "blackhole", "the section must be a block", Number);
                           return;
                        end if;
                        Saw_Section := True;
                        In_Section := True;
                        exit Once;
                     end if;
                     if not In_Section then
                        exit Once;
                     end if;
                     if Content = "-" or else Starts_With (Content, "- ") then
                        Outcome := Bad (Not_Supported, "text", "a list", Number);
                        return;
                     end if;
                     Split_KV (Content, Key, Val, Good);
                     if not Good then
                        Outcome := Bad (Bad_Syntax, "text", "a line that is not key: value", Number);
                        return;
                     end if;
                     if Indent1 = 0 then
                        Indent1 := Indent;
                     elsif Indent = Indent1 then
                        Header := Null_Unbounded_String;
                     elsif Indent < Indent1 or else Length (Header) = 0 then
                        Outcome := Bad (Bad_Syntax, "text", "bad indentation", Number);
                        return;
                     elsif Indent2 = 0 then
                        Indent2 := Indent;
                        Level := 2;
                     elsif Indent = Indent2 then
                        Level := 2;
                     elsif Indent > Indent2 then
                        Outcome := Bad (Too_Deep, To_String (Key), "more than two levels below the section", Number);
                        return;
                     else
                        Outcome := Bad (Bad_Syntax, "text", "bad indentation", Number);
                        return;
                     end if;
                     if Length (Val) > 0 and then Element (Val, 1) in '{' | '[' | '&' | '*' | '!' | '|' | '>' then
                        Outcome := Bad (Not_Supported, To_String (Key), "flow, anchor, tag or multi-line text", Number);
                        return;
                     end if;
                     Full := Key;
                     Pending := 0;
                     if Level = 2 then
                        Full := (if Key = "set" then Header else Header & "." & Key);
                     end if;
                     if Length (Val) = 0 then
                        Pending := Number;
                        Pending_Indent := Indent;
                        if Level = 1 then
                           Header := Key;
                        end if;
                        exit Once;
                     end if;
                     if Level = 1 then
                        Header := Null_Unbounded_String;
                     end if;
                     if Seen (Entries, To_String (Full)) then
                        Outcome := Bad (Duplicate_Key, To_String (Full), "the key appears two times", Number);
                        return;
                     end if;
                     declare
                        Unquoted : Unbounded_String;
                     begin
                        Unquote (To_String (Val), Unquoted, Good);
                        if not Good then
                           Outcome := Bad (Bad_Syntax, To_String (Full), "a quote is not closed", Number);
                           return;
                        end if;
                        Entries.Append (Config_Entry'(Number, Full, Unquoted, Null_Unbounded_String));
                     end;
                     exit Once;
                     end loop Once;
                  end;
               end;
            end if;
         end;
      end loop;
      if Pending > 0 then
         Outcome := Bad (Bad_Syntax, "text", "a key without a value", Pending);
      end if;
   end Parse_Yaml;
   pragma Annotate (Gnatcheck, Exempt_Off, "Metrics_Cyclomatic_Complexity");

   function Env_Key (Name : String) return String is
      Key : constant String := Lower (Name (Name'First + Env_Prefix'Length .. Name'Last));
      Out_Text : Unbounded_String;
      I : Natural := Key'First;
   begin
      while I <= Key'Last loop
         if I < Key'Last and then Key (I) = '_' and then Key (I + 1) = '_' then
            Append (Out_Text, '.');
            I := I + 2;
         else
            Append (Out_Text, Key (I));
            I := I + 1;
         end if;
      end loop;
      return To_String (Out_Text);
   end Env_Key;

   --  Reads the text of a .env file (spec/settings.md section 3.2).
   procedure Parse_Env (Text : String; Entries : out Entry_Vectors.Vector; Outcome : out Result) is
      T : constant String := Norm (Text);
      Start : Positive := 1;
      Number : Natural := 0;
      Done : Boolean := False;
   begin
      Entries.Clear;
      Outcome := Success;
      while not Done loop
         declare
            Stop : constant Natural := Ada.Strings.Fixed.Index (T, "" & LF, Start);
            Last : constant Natural := (if Stop = 0 then T'Last else Stop - 1);
            Line : constant String := (if Last >= Start then Trim (T (Start .. Last)) else "");
            Line_No_CR : constant String :=
              (if Line'Length > 0 and then Line (Line'Last) = CR then Trim (Line (1 .. Line'Last - 1)) else Line);
         begin
            Number := Number + 1;
            Done := Stop = 0;
            Start := Stop + 1;
            if Line_No_CR'Length > 0 and then Line_No_CR (1) /= '#' then
               declare
                  Item : constant String :=
                    (if Starts_With (Line_No_CR, "export ") then Trim (Line_No_CR (8 .. Line_No_CR'Last)) else Line_No_CR);
                  Eq : constant Natural := Ada.Strings.Fixed.Index (Item, "=");
                  Name : constant String := (if Eq = 0 then Item else Trim (Item (1 .. Eq - 1)));
               begin
                  if Starts_With (Name, Env_Prefix) then
                     if Eq = 0 then
                        Outcome := Bad (Bad_Syntax, Name, "a name without =", Number);
                        return;
                     end if;
                     declare
                        Value : Unbounded_String;
                        Good : Boolean;
                        Key : constant String := Env_Key (Name);
                     begin
                        Unquote (Trim (Item (Eq + 1 .. Item'Last)), Value, Good);
                        if not Good then
                           Outcome := Bad (Bad_Syntax, Name, "a quote is not closed", Number);
                           return;
                        elsif Seen (Entries, Key) then
                           Outcome := Bad (Duplicate_Key, Key, "the variable appears two times", Number);
                           return;
                        end if;
                        Entries.Append (Config_Entry'(Number, To_Unbounded_String (Key), Value, Null_Unbounded_String));
                     end;
                  end if;
               end;
            end if;
         end;
      end loop;
   end Parse_Env;

   --  Applies one entry; the error has the line and the argument of the entry.
   procedure Apply_One (S : in out Settings_Type; E : Config_Entry; Outcome : out Result) is
      Key : constant String := To_String (E.Key);
      Text : constant String := To_String (E.Value);
      Slot : Integer;
      SD_Only : Boolean;
      V : Real;
      Good : Boolean;
   begin
      Parse_Number (Text, V, Good);
      Lookup (Key, Slot, SD_Only);
      if Field_Of (Key) >= 0 then
         if Good then
            Outcome := Failure (Unknown_Set, Key, "unknown set """ & Text & """");
         else
            Settings_Set_Named (S, Key, Text, Outcome);
         end if;
      elsif Slot < 0 then
         Outcome := Unknown_Key (Key);
      elsif not Good then
         Outcome := Failure (Bad_Number, Key, "not a number: """ & Text & """");
      else
         Settings_Set (S, Key, (V, 0.0), Outcome);
      end if;
      if Outcome.Status /= Ok then
         Outcome.Line := E.Line;
         if Length (E.Name) > 0 then
            Outcome.Argument := E.Name;
         end if;
      end if;
   end Apply_One;

   --  Sets first, then values, then standard deviations, so the order of the lines does not matter.
   --  It changes nothing on error and reports the error of the first line.
   procedure Apply_Entries
     (S : in out Settings_Type; Entries : Entry_Vectors.Vector; Count : out Natural; Outcome : out Result)
   is
      T : Settings_Type := S;
      First : Result := Success;
      Have_Error : Boolean := False;
   begin
      Count := 0;
      for Pass in 0 .. 2 loop
         for E of Entries loop
            declare
               Slot : Integer;
               SD_Only : Boolean;
               Class : Natural := 1;
               R : Result;
            begin
               Lookup (To_String (E.Key), Slot, SD_Only);
               if Field_Of (To_String (E.Key)) >= 0 then
                  Class := 0;
               elsif Slot >= 0 and then SD_Only then
                  Class := 2;
               end if;
               if Class = Pass then
                  Apply_One (T, E, R);
                  if R.Status /= Ok and then (not Have_Error or else R.Line < First.Line) then
                     First := R;
                     Have_Error := True;
                  end if;
               end if;
            end;
         end loop;
      end loop;
      if Have_Error then
         Outcome := First;
      else
         S := T;
         Count := Natural (Entries.Length);
         Outcome := Success;
      end if;
   end Apply_Entries;

   procedure Settings_Apply_Yaml
     (S : in out Settings_Type; Text : String; Count : out Natural; Outcome : out Result)
   is
      Entries : Entry_Vectors.Vector;
   begin
      Count := 0;
      Parse_Yaml (Text, Entries, Outcome);
      if Outcome.Status = Ok then
         Apply_Entries (S, Entries, Count, Outcome);
      end if;
   end Settings_Apply_Yaml;

   procedure Settings_Apply_Env_Text
     (S : in out Settings_Type; Text : String; Count : out Natural; Outcome : out Result)
   is
      Entries : Entry_Vectors.Vector;
   begin
      Count := 0;
      Parse_Env (Text, Entries, Outcome);
      if Outcome.Status = Ok then
         Apply_Entries (S, Entries, Count, Outcome);
      end if;
   end Settings_Apply_Env_Text;

   procedure Settings_Apply_Env_Var
     (S : in out Settings_Type; Name, Value : String; Applied : out Boolean; Outcome : out Result)
   is
      Entries : Entry_Vectors.Vector;
      Count : Natural;
   begin
      Applied := False;
      Outcome := Success;
      if Starts_With (Name, Env_Prefix) then
         Entries.Append (Config_Entry'(0, To_Unbounded_String (Env_Key (Name)), To_Unbounded_String (Trim (Value)),
                          To_Unbounded_String (Name)));
         Apply_Entries (S, Entries, Count, Outcome);
         Applied := Outcome.Status = Ok;
      end if;
   end Settings_Apply_Env_Var;

   procedure Settings_From_Yaml (Text : String; S : out Settings_Type; Outcome : out Result) is
      Count : Natural;
   begin
      S := Settings_Default;
      Settings_Apply_Yaml (S, Text, Count, Outcome);
   end Settings_From_Yaml;

   procedure Settings_From_File (Path : String; S : out Settings_Type; Outcome : out Result) is
      File : Ada.Text_IO.File_Type;
      Text : Unbounded_String;
      Count : Natural;
   begin
      S := Settings_Default;
      begin
         Ada.Text_IO.Open (File, Ada.Text_IO.In_File, Path);
         while not Ada.Text_IO.End_Of_File (File) loop
            Append (Text, Ada.Text_IO.Get_Line (File));
            Append (Text, LF);
         end loop;
         Ada.Text_IO.Close (File);
      exception
         when Ada.IO_Exceptions.Name_Error | Ada.IO_Exceptions.Use_Error | Ada.IO_Exceptions.Data_Error
            | Ada.IO_Exceptions.Device_Error | Ada.IO_Exceptions.End_Error | Ada.IO_Exceptions.Status_Error =>
            if Ada.Text_IO.Is_Open (File) then
               Ada.Text_IO.Close (File);
            end if;
            Outcome := Failure (Io, "file", "cannot read the file """ & Path & """");
            return;
      end;
      Settings_Apply_Yaml (S, To_String (Text), Count, Outcome);
   end Settings_From_File;

   package String_Maps is new Ada.Containers.Indefinite_Ordered_Maps (String, String);

   procedure Apply_Environment (S : in out Settings_Type; Outcome : out Result) is
      Found : String_Maps.Map;
      Entries : Entry_Vectors.Vector;
      Count : Natural;

      procedure Collect (Name, Value : String) is
      begin
         if Starts_With (Name, Env_Prefix) then
            Found.Include (Name, Value);
         end if;
      end Collect;
   begin
      Ada.Environment_Variables.Iterate (Collect'Access);
      for C in Found.Iterate loop
         Entries.Append (Config_Entry'(0, To_Unbounded_String (Env_Key (String_Maps.Key (C))),
                          To_Unbounded_String (Trim (String_Maps.Element (C))),
                          To_Unbounded_String (String_Maps.Key (C))));
      end loop;
      Apply_Entries (S, Entries, Count, Outcome);
   end Apply_Environment;

   procedure Settings_From_Env (S : out Settings_Type; Outcome : out Result) is
   begin
      S := Settings_Default;
      Apply_Environment (S, Outcome);
   end Settings_From_Env;

   procedure Settings_From_Config (S : out Settings_Type; Outcome : out Result) is
   begin
      S := Settings_Default;
      Outcome := Success;
      if Ada.Environment_Variables.Exists ("RICEMATH_CONFIG")
        and then Ada.Environment_Variables.Value ("RICEMATH_CONFIG") /= ""
      then
         Settings_From_File (Ada.Environment_Variables.Value ("RICEMATH_CONFIG"), S, Outcome);
         if Outcome.Status /= Ok then
            S := Settings_Default;
            return;
         end if;
      end if;
      Apply_Environment (S, Outcome);
   end Settings_From_Config;

   ---------------------------------------------------------------------------
   --  Written text

   function Settings_Yaml (S : Settings_Type) return String is
      Text : Unbounded_String := To_Unbounded_String ("blackhole:" & LF);

      function Cite (Info : Info_Type) return String is
         C : constant String := To_String (Info.Citation);
         P : constant Natural := Ada.Strings.Fixed.Index (C, " (");
      begin
         return (if P = 0 then C else C (C'First .. P - 1));
      end Cite;

      procedure Line (Indent, Key : String; V : Real; Cite_Text : String) is
      begin
         Append (Text, Indent & Key & ": " & Format_Number (V) & "   # " & Cite_Text & LF);
      end Line;

      procedure Pair (Indent, Key : String; M : Measured; Cite_Text : String) is
      begin
         Line (Indent, Key, M.Value, Cite_Text);
         if M.SD /= 0.0 then
            Line (Indent, Key & "_sd", M.SD, Cite_Text);
         end if;
      end Pair;
   begin
      for Info of Infos loop
         declare
            Key : constant String := To_String (Info.Key);
            F : constant Integer := Field_Of (Key);
         begin
            if F < 0 then
               Pair ("  ", Key, S.Vals (Slot_Of (Key)), Cite (Info));
            else
               Append (Text, "  " & Key & ":" & LF & "    set: " & To_String (Set_Keys (S.Sets (F)))
                       & "   # " & Cite (Info) & LF);
               for I in S.Vals'Range loop
                  if Slot_Fields (I) = F then
                     Pair ("    ", To_String (Slot_Coefficients (I)), S.Vals (I), Cite (Info));
                  end if;
               end loop;
            end if;
         end;
      end loop;
      return To_String (Text);
   end Settings_Yaml;

   function Settings_Fingerprint (S : Settings_Type) return Interfaces.Unsigned_64 is
      H : Interfaces.Unsigned_64 := 14_695_981_039_346_656_037;
   begin
      for C of Settings_Yaml (S) loop
         H := H xor Interfaces.Unsigned_64 (Character'Pos (C));
         H := H * 1_099_511_628_211;
      end loop;
      return H;
   end Settings_Fingerprint;

   function Settings_Describe (S : Settings_Type) return Description_Array is
      Out_List : Description_Array (1 .. Num_Infos);
   begin
      for N in Out_List'Range loop
         declare
            Info : constant Info_Type := Infos (N - 1);
            F : constant Integer := Field_Of (To_String (Info.Key));
            D : Description;
         begin
            D.Key := Info.Key;
            D.Unit := Info.Unit;
            D.Citation := Info.Citation;
            D.Locator := Info.Locator;
            D.Text := Info.Text;
            if F >= 0 then
               D.Is_Set := True;
               D.Set := Set_Keys (S.Sets (F));
            else
               D.Value := S.Vals (Slot_Of (To_String (Info.Key))).Value;
               D.SD := S.Vals (Slot_Of (To_String (Info.Key))).SD;
            end if;
            Out_List (N) := D;
         end;
      end loop;
      return Out_List;
   end Settings_Describe;

   ---------------------------------------------------------------------------
   --  The default settings of the process

   protected State is
      function Is_Loaded return Boolean;
      function Value return Settings_Type;
      function Error return Result;
      procedure Store (S : Settings_Type; R : Result; Force : Boolean);
   private
      Loaded : Boolean := False;
      Current : Settings_Type := Settings_Default;
      Last_Error : Result;
   end State;

   protected body State is
      function Is_Loaded return Boolean is (Loaded);
      function Value return Settings_Type is (Current);
      function Error return Result is (Last_Error);
      procedure Store (S : Settings_Type; R : Result; Force : Boolean) is
      begin
         if Force or else not Loaded then
            Current := S;
            Last_Error := R;
            Loaded := True;
         end if;
      end Store;
   end State;

   procedure Load is
      S : Settings_Type;
      R : Result;
   begin
      if not State.Is_Loaded then
         Settings_From_Config (S, R);
         if R.Status /= Ok then
            S := Settings_Default;
         end if;
         State.Store (S, R, Force => False);
      end if;
   end Load;

   function Default_Settings return Settings_Type is
   begin
      Load;
      return State.Value;
   end Default_Settings;

   function Default_Settings_Result return Result is
   begin
      Load;
      return State.Error;
   end Default_Settings_Result;

   procedure Set_Default_Settings (S : Settings_Type; Outcome : out Result) is
   begin
      Outcome := Settings_Validate (S);
      if Outcome.Status = Ok then
         State.Store (S, Success, Force => True);
      end if;
   end Set_Default_Settings;

end Ricemath_Blackhole.Settings;
