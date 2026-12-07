with Ada.Text_IO;   use Ada.Text_IO;
with TMR_Voter;      use TMR_Voter;
with Array_Stats;    use Array_Stats;

procedure Sparkdemo is
   Samples  : constant Int_Vector := (10, -3, 42, 7, 42, -99, 25);
   M        : Integer;
   Total    : Long_Long_Integer;
   Ch1, Ch2, Ch3 : Boolean;
begin
   -- 1) TMR 投票
   Ch1 := True;  Ch2 := True;  Ch3 := False;
   Put_Line ("TMR vote (T,T,F) = " & Boolean'Image (Vote (Ch1, Ch2, Ch3))
             & ",  count = " & Natural'Image (TMR_Voter.Count (Ch1, Ch2, Ch3)));
   Ch2 := False;
   Put_Line ("TMR vote (T,F,F) = " & Boolean'Image (Vote (Ch1, Ch2, Ch3))
             & ",  count = " & Natural'Image (TMR_Voter.Count (Ch1, Ch2, Ch3)));

   -- 2) 数组统计（前置条件全部满足，运行时检查通过）
   M     := Max_Element (Samples);
   Total := Sum (Samples);
   Put_Line ("Max  = " & Integer'Image (M));
   Put_Line ("Sum  = " & Long_Long_Integer'Image (Total));
   Put_Line ("Div  = " & Integer'Image (Safe_Div (144, 12)));

   Put_Line ("All runtime assertions passed.");
end Sparkdemo;
