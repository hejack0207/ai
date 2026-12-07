import Mathlib.Tactic

-- UI 需求规范验证 - 形式化证明 (Lean 4.13.0 + Mathlib)
-- 场景：一个简单的登录表单验证系统

-- 用户名验证：非空
def usernameValid (username : String) : Bool :=
  username.length > 0

-- 密码强度验证：长度 ≥ 8，包含数字和字母
def passwordStrong (password : String) : Bool :=
  password.length ≥ 8 ∧
  (password.any Char.isDigit) ∧
  (password.any Char.isAlpha)

-- 密码确认验证
def passwordsMatch (password confirm : String) : Bool :=
  password = confirm

-- 记住我功能：如果勾选则用户名非空
def rememberMeValid (remember : Bool) (username : String) : Bool :=
  (remember → username.length > 0)

-- 登录尝试次数限制
def loginAttemptsValid (attempts : Nat) : Bool :=
  attempts ≤ 3

-- 完整登录表单验证
structure LoginForm where
  username : String
  password : String
  confirmPassword : String
  rememberMe : Bool
  attemptCount : Nat

def formValid (form : LoginForm) : Bool :=
  usernameValid form.username ∧
  passwordStrong form.password ∧
  passwordsMatch form.password form.confirmPassword ∧
  rememberMeValid form.rememberMe form.username ∧
  loginAttemptsValid form.attemptCount

-- 验证结果类型
inductive ValidationResult where
  | success : ValidationResult
  | failure : String → ValidationResult

def validateForm (form : LoginForm) : ValidationResult :=
  if !usernameValid form.username then
    ValidationResult.failure "用户名不能为空"
  else if !passwordStrong form.password then
    ValidationResult.failure "密码长度至少8位，且需包含数字和字母"
  else if !passwordsMatch form.password form.confirmPassword then
    ValidationResult.failure "两次输入的密码不一致"
  else if !rememberMeValid form.rememberMe form.username then
    ValidationResult.failure "勾选记住我时用户名不能为空"
  else if !loginAttemptsValid form.attemptCount then
    ValidationResult.failure "登录尝试次数超限，请稍后再试"
  else
    ValidationResult.success

-- ============================================================
-- 等价性定理
-- ============================================================

theorem usernameValid_eq (username : String) : usernameValid username = true ↔ username.length > 0 := by
  simp [usernameValid]

theorem passwordStrong_eq (password : String) : passwordStrong password = true ↔ password.length ≥ 8 ∧ (password.any Char.isDigit = true) ∧ (password.any Char.isAlpha = true) := by
  simp [passwordStrong]

theorem passwordsMatch_eq (password confirm : String) : passwordsMatch password confirm = true ↔ password = confirm := by
  simp [passwordsMatch]

theorem rememberMeValid_eq (remember : Bool) (username : String) : rememberMeValid remember username = true ↔ (remember = true → username.length > 0) := by
  simp [rememberMeValid]
  cases remember <;> simp_all

theorem loginAttemptsValid_eq (attempts : Nat) : loginAttemptsValid attempts = true ↔ attempts ≤ 3 := by
  simp [loginAttemptsValid]

-- ============================================================
-- 核心定理：split_ifs 分解 if-then-else 链，simp_all / aesop 收尾
-- ============================================================

theorem validateForm_spec (form : LoginForm) :
    validateForm form = ValidationResult.success ↔ formValid form = true := by
  rcases form with ⟨u, p, c, r, a⟩
  simp only [validateForm, formValid]
  split_ifs <;> simp_all [usernameValid, passwordStrong, passwordsMatch,
    rememberMeValid, loginAttemptsValid]
  <;> try aesop
  <;> try omega
