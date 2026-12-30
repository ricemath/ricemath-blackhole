with Test_Support;

--  The coverage rule: each function of the C header (the plain form and each form with _u or
--  _propagate) has an Ada subprogram, or ada/README.md names it with a reason.
package Header_Coverage is

   type Report is record
      Found   : Natural := 0;               --  the number of names read from the header
      Missing : Test_Support.Text_Vectors.Vector;  --  names with neither a subprogram nor a reason
   end record;

   function Names (Header_Text : String) return Test_Support.Text_Vectors.Vector;
   --  The function names of the header without the prefix rm_blackhole_, each one once.

   function Check (Header_Text, Ada_Specs, Readme_Text : String) return Report;
   --  Ada_Specs is the text of all the .ads files of ada/src.

   function Passed (R : Report) return Boolean;
   --  False when no name was found, whatever Missing holds.

   function Good_Reason (Reason : String) return Boolean;
   --  A reason is a sentence of at least 5 words that is not "not written yet" or a like word.

end Header_Coverage;
