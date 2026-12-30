with Ada.Strings.Unbounded;
with Ada.Containers.Vectors;
with AUnit.Test_Cases;

--  Helpers of the tests: file reading and text splitting. The tests run with the folder ada/ as the
--  current folder.
package Test_Support is

   package Text_Vectors is new Ada.Containers.Vectors (Natural, Ada.Strings.Unbounded.Unbounded_String,
                                                       Ada.Strings.Unbounded."=");

   --  The base of each test case.
   type Base_Test is abstract new AUnit.Test_Cases.Test_Case with null record;

   Repo_Root : constant String := "..";

   function Read_File (Path : String) return String;
   --  The whole file; lines end with LF.

   function Split (Text : String; Separator : Character) return Text_Vectors.Vector;
   --  An empty text gives one empty item.

end Test_Support;
