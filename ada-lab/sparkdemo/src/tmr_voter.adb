package body TMR_Voter with SPARK_Mode is

   function Count (A, B, C : Boolean) return Natural is
   begin
      return Boolean'Pos (A) + Boolean'Pos (B) + Boolean'Pos (C);
   end Count;

   function Vote (A, B, C : Boolean) return Boolean is
   begin
      return Count (A, B, C) >= 2;
   end Vote;

end TMR_Voter;
