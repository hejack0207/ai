-- 故意制造逻辑矛盾：需求之间互斥
-- 需求 A：密码必须 ≥ 20 位
-- 需求 B：密码必须 = "weak" (测试用例需要)
-- 这两个需求互斥：无法同时满足

def passwordStrong (password : String) : Bool :=
  password.length ≥ 20 ∧
  (password.any Char.isDigit) ∧
  (password.any Char.isAlpha)

def testContradiction : Bool :=
  -- 尝试构造一个同时满足两个互斥需求的密码
  let p1 : Bool := ("weak".length ≥ 20)  -- false
  let p2 : Bool := ("weak" = "weak")     -- true
  p1 && p2  -- 结果必为 false

#eval testContradiction
