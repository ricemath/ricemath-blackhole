with Ada.Strings.Fixed;
with Ada.Strings.Unbounded;

package body Header_Coverage is

   use Ada.Strings.Unbounded;
   use Test_Support;

   Prefix : constant String := "rm_blackhole_";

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

   function Word_Char (C : Character) return Boolean is (C in 'a' .. 'z' | '0' .. '9' | '_');

   function Contains (V : Text_Vectors.Vector; Item : String) return Boolean is
     (for some X of V => To_String (X) = Item);

   function Names (Header_Text : String) return Text_Vectors.Vector is
      Result : Text_Vectors.Vector;
      I : Natural := Header_Text'First;
   begin
      while I <= Header_Text'Last loop
         if I + Prefix'Length <= Header_Text'Last
           and then Header_Text (I .. I + Prefix'Length - 1) = Prefix
           and then (I = Header_Text'First or else not Word_Char (Header_Text (I - 1)))
         then
            declare
               Start : constant Positive := I + Prefix'Length;
               Stop : Natural := Start;
            begin
               while Stop <= Header_Text'Last and then Word_Char (Header_Text (Stop)) loop
                  Stop := Stop + 1;
               end loop;
               if Stop <= Header_Text'Last and then Header_Text (Stop) = '(' and then Stop > Start
                 and then not Contains (Result, Header_Text (Start .. Stop - 1))
               then
                  Result.Append (To_Unbounded_String (Header_Text (Start .. Stop - 1)));
               end if;
               I := Stop;
            end;
         else
            I := I + 1;
         end if;
      end loop;
      return Result;
   end Names;

   --  The names that follow the word function or procedure in Ada text.
   function Declared (Ada_Specs : String) return Text_Vectors.Vector is
      Text : constant String := Lower (Ada_Specs);
      Result : Text_Vectors.Vector;
      I : Natural := Text'First;
      Previous : Unbounded_String;
   begin
      while I <= Text'Last loop
         if Word_Char (Text (I)) then
            declare
               Stop : Natural := I;
            begin
               while Stop <= Text'Last and then Word_Char (Text (Stop)) loop
                  Stop := Stop + 1;
               end loop;
               if Previous = "function" or else Previous = "procedure" then
                  Result.Append (To_Unbounded_String (Text (I .. Stop - 1)));
               end if;
               Previous := To_Unbounded_String (Text (I .. Stop - 1));
               I := Stop;
            end;
         else
            I := I + 1;
         end if;
      end loop;
      return Result;
   end Declared;

   function Good_Reason (Reason : String) return Boolean is
      Text : constant String := Lower (Ada.Strings.Fixed.Trim (Reason, Ada.Strings.Both));
      Words : Natural := 0;
      In_Word : Boolean := False;
   begin
      for C of Text loop
         if C = ' ' then
            In_Word := False;
         elsif not In_Word then
            In_Word := True;
            Words := Words + 1;
         end if;
      end loop;
      return Words >= 5
        and then Ada.Strings.Fixed.Index (Text, "not written yet") = 0
        and then Ada.Strings.Fixed.Index (Text, "not yet") = 0
        and then Ada.Strings.Fixed.Index (Text, "todo") = 0
        and then Ada.Strings.Fixed.Index (Text, "tbd") = 0;
   end Good_Reason;

   --  A README line "- `name`: reason" names a function with its reason.
   function Has_Reason (Readme_Text, Name : String) return Boolean is
      Lines : constant Text_Vectors.Vector := Split (Readme_Text, Character'Val (10));
      Marker : constant String := "- `" & Name & "`:";
   begin
      for L of Lines loop
         declare
            Line : constant String := To_String (L);
         begin
            if Line'Length > Marker'Length and then Line (Line'First .. Line'First + Marker'Length - 1) = Marker
              and then Good_Reason (Line (Line'First + Marker'Length .. Line'Last))
            then
               return True;
            end if;
         end;
      end loop;
      return False;
   end Has_Reason;

   function Check (Header_Text, Ada_Specs, Readme_Text : String) return Report is
      All_Names : constant Text_Vectors.Vector := Names (Header_Text);
      Have : constant Text_Vectors.Vector := Declared (Ada_Specs);
      R : Report;
   begin
      R.Found := Natural (All_Names.Length);
      for N of All_Names loop
         if not Contains (Have, To_String (N)) and then not Has_Reason (Readme_Text, To_String (N)) then
            R.Missing.Append (N);
         end if;
      end loop;
      return R;
   end Check;

   function Passed (R : Report) return Boolean is (R.Found > 0 and then R.Missing.Is_Empty);

end Header_Coverage;
