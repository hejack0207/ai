-- UI 需求规范验证 - 使用 Lean 4 形式化验证需求的一致性
-- 场景：一个简单的登录表单验证系统
-- 需求：
-- 1. 用户名不能为空
-- 2. 密码长度至少 8 位
-- 3. 密码必须包含至少一个数字和一个字母
-- 4. 确认密码必须与密码一致
-- 5. 如果勾选"记住我"，则需要保存用户名到本地存储
-- 6. 登录失败最多重试 3 次，超过则锁定 15 分钟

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
  remember → username.length > 0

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

-- 测试用例
def testValidForm : Bool :=
  let form := { username := "user123", password := "Pass1234", confirmPassword := "Pass1234", rememberMe := true, attemptCount := 1 }
  match validateForm form with
  | ValidationResult.success => true
  | _ => false

def testEmptyUsername : Bool :=
  let form := { username := "", password := "Pass1234", confirmPassword := "Pass1234", rememberMe := false, attemptCount := 0 }
  match validateForm form with
  | ValidationResult.failure "用户名不能为空" => true
  | _ => false

def testWeakPassword : Bool :=
  let form := { username := "user123", password := "weak", confirmPassword := "weak", rememberMe := false, attemptCount := 0 }
  match validateForm form with
  | ValidationResult.failure "密码长度至少8位，且需包含数字和字母" => true
  | _ => false

def testMismatchPassword : Bool :=
  let form := { username := "user123", password := "Pass1234", confirmPassword := "Pass5678", rememberMe := false, attemptCount := 0 }
  match validateForm form with
  | ValidationResult.failure "两次输入的密码不一致" => true
  | _ => false

def testRememberMeEmptyUsername : Bool :=
  let form := { username := "", password := "Pass1234", confirmPassword := "Pass1234", rememberMe := true, attemptCount := 0 }
  match validateForm form with
  | ValidationResult.failure "勾选记住我时用户名不能为空" => true
  | _ => false

def testExceededAttempts : Bool :=
  let form := { username := "user123", password := "Pass1234", confirmPassword := "Pass1234", rememberMe := false, attemptCount := 4 }
  match validateForm form with
  | ValidationResult.failure "登录尝试次数超限，请稍后再试" => true
  | _ => false

-- 运行所有测试
def runAllTests : Bool :=
  testValidForm && testEmptyUsername && testWeakPassword && testMismatchPassword && testRememberMeEmptyUsername && testExceededAttempts

#eval runAllTests
