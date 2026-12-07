-- UI 需求规范验证 - 故意制造不自洽需求
-- 修改需求 2：密码长度至少 20 位（与需求 3 冲突：weak 只有 4 位）
-- 修改需求 6：登录失败最多重试 2 次（与测试用例 attemptCount := 4 冲突）

-- 用户名验证：非空
def usernameValid (username : String) : Bool :=
  username.length > 0

-- 密码强度验证：长度 ≥ 20（改为 20，与需求 3 冲突）
def passwordStrong (password : String) : Bool :=
  password.length ≥ 20 ∧
  (password.any Char.isDigit) ∧
  (password.any Char.isAlpha)

-- 密码确认验证
def passwordsMatch (password confirm : String) : Bool :=
  password = confirm

-- 记住我功能：如果勾选则用户名非空
def rememberMeValid (remember : Bool) (username : String) : Bool :=
  remember → username.length > 0

-- 登录尝试次数限制：改为 ≤ 2
def loginAttemptsValid (attempts : Nat) : Bool :=
  attempts ≤ 2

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

inductive ValidationResult where
  | success : ValidationResult
  | failure : String → ValidationResult

def validateForm (form : LoginForm) : ValidationResult :=
  if !usernameValid form.username then
    ValidationResult.failure "用户名不能为空"
  else if !passwordStrong form.password then
    ValidationResult.failure "密码长度至少20位，且需包含数字和字母"
  else if !passwordsMatch form.password form.confirmPassword then
    ValidationResult.failure "两次输入的密码不一致"
  else if !rememberMeValid form.rememberMe form.username then
    ValidationResult.failure "勾选记住我时用户名不能为空"
  else if !loginAttemptsValid form.attemptCount then
    ValidationResult.failure "登录尝试次数超限，请稍后再试"
  else
    ValidationResult.success

def testValidForm : Bool :=
  let form := { username := "user123", password := "Pass1234", confirmPassword := "Pass1234", rememberMe := true, attemptCount := 1 }
  match validateForm form with
  | ValidationResult.success => true
  | _ => false

#eval testValidForm
