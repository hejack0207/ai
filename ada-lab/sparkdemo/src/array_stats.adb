package body Array_Stats with SPARK_Mode is

   function Safe_Div (Num, Den : Integer) return Integer is
   begin
      return Num / Den;   -- 除零证明义务由前条件 Den /= 0 消解
   end Safe_Div;

   function Sum (X : Int_Vector) return Long_Long_Integer is
      Acc : Long_Long_Integer := 0;
   begin
      for I in X'Range loop
         -- 位置相关不变式（可归纳）：已处理元素个数 = I - X'First，
         -- 故 |Acc| ≤ 个数 × 单元素最大绝对值 (2^31)，
         -- 结合 Pre (X'Length ≤ 1000) 远小于 2^63 ⇒ 加法无溢出
         pragma Loop_Invariant
           (Acc >= -(Long_Long_Integer (I - X'First) * 2_147_483_648)
            and then
            Acc <= Long_Long_Integer (I - X'First) * 2_147_483_648);
         -- 每次加法自动生成 overflow check 证明义务
         Acc := Acc + Long_Long_Integer (X (I));
      end loop;
      return Acc;
   end Sum;

   function Max_Element (X : Int_Vector) return Integer is
      Best : Integer := X (X'First);   -- 非空前条件保证 First 有效
   begin
      for I in X'Range loop
         -- 首次迭代 (I = X'First)：∀ 空区间真空成立，锚点 Best = X(First) 成立
         -- 之后：Best 是已扫描区间 [First, I-1] 的最大值且是其中某个真实元素
         pragma Loop_Invariant
           ((for all K in X'First .. I - 1 => Best >= X (K))
            and then
            (Best = X (X'First)
             or else (for some J in X'First .. I - 1 => Best = X (J))));
         if I > X'First and then X (I) > Best then
            Best := X (I);
         end if;
      end loop;
      return Best;
   end Max_Element;

end Array_Stats;
