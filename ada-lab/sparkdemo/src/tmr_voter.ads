-- 三模冗余 (TMR) 投票器 — 航电典型设计
-- SPARK 形式化验证：证明多数投票逻辑的正确性
package TMR_Voter with SPARK_Mode is

   -- 三个通道投票：至少两个通道同意则输出同意
   function Vote (A, B, C : Boolean) return Boolean
     with Post => Vote'Result = ((A and B) or (A and C) or (B and C));

   -- 统计同意票数
   function Count (A, B, C : Boolean) return Natural
     with Post => Count'Result = Boolean'Pos (A) + Boolean'Pos (B)
                  + Boolean'Pos (C);

end TMR_Voter;
