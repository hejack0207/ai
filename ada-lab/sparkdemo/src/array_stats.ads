-- 数组统计算法 — SPARK 形式化验证核心示例
-- 证明点：数组越界 (bound check)、整数溢出 (overflow check)、
--         前后条件 (pre/postcondition)、循环不变式 (loop invariant)
package Array_Stats with SPARK_Mode is

   type Int_Vector is array (Positive range <>) of Integer;

   -- 求最大元素：前条件要求非空
   -- 后条件：结果 ≥ 所有元素，且结果等于其中某个元素（不虚构值）
   function Max_Element (X : Int_Vector) return Integer
     with Pre  => X'Length > 0,
          Post => (for all I in X'Range => Max_Element'Result >= X (I))
                  and then (for some I in X'Range => Max_Element'Result = X (I));

   -- 安全除法：前条件排除除零，且排除 Integer'First / -1 溢出
   function Safe_Div (Num, Den : Integer) return Integer
     with Pre => Den /= 0
                 and then not (Num = Integer'First and Den = -1);

   -- 求和：元素个数受限，配合循环不变式可证明无 64 位溢出
   function Sum (X : Int_Vector) return Long_Long_Integer
     with Pre => X'Length <= 1_000;

end Array_Stats;
