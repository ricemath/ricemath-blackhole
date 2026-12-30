with AUnit;
with Test_Support;

package Accretion_Tests is
   type Test is new Test_Support.Base_Test with null record;
   overriding procedure Register_Tests (T : in out Test);
   overriding function Name (T : Test) return AUnit.Message_String;

end Accretion_Tests;
