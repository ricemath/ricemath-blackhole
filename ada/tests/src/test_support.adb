with Ada.Characters.Latin_1;
with Ada.Text_IO;

package body Test_Support is

   use Ada.Strings.Unbounded;

   function Read_File (Path : String) return String is
      File : Ada.Text_IO.File_Type;
      Text : Unbounded_String;
   begin
      Ada.Text_IO.Open (File, Ada.Text_IO.In_File, Path);
      while not Ada.Text_IO.End_Of_File (File) loop
         Append (Text, Ada.Text_IO.Get_Line (File));
         Append (Text, Ada.Characters.Latin_1.LF);
      end loop;
      Ada.Text_IO.Close (File);
      return To_String (Text);
   end Read_File;

   function Split (Text : String; Separator : Character) return Text_Vectors.Vector is
      Result : Text_Vectors.Vector;
      Start : Natural := Text'First;
   begin
      for I in Text'Range loop
         if Text (I) = Separator then
            Result.Append (To_Unbounded_String (Text (Start .. I - 1)));
            Start := I + 1;
         end if;
      end loop;
      Result.Append (To_Unbounded_String (Text (Start .. Text'Last)));
      return Result;
   end Split;

end Test_Support;
