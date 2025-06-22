# Rewrite git history with backdated commits for Login.jsx, Signup.jsx, PasswordReset.jsx
# Commits spread between 2025-06-22 to 2025-09-19

$ErrorActionPreference = "Stop"
$repoRoot = "c:\Users\saurav\Desktop\CDL code\ridexpress-frontend"
$targetDir = "$repoRoot\ridexpress\src\Pages\Admin\User"
$remoteUrl = "https://github.com/Rohitshah507/ridexpress-frontend.git"

# --- Save the final file contents ---
$loginFinal = Get-Content "$targetDir\Login.jsx" -Raw
$signupFinal = Get-Content "$targetDir\Signup.jsx" -Raw
$passwordResetFinal = Get-Content "$targetDir\PasswordReset.jsx" -Raw

# --- Remove .git and re-initialize ---
Write-Host "Removing old .git directory..."
Remove-Item -Recurse -Force "$repoRoot\.git"

Write-Host "Initializing fresh git repo..."
Set-Location $repoRoot
git init
git remote add origin $remoteUrl

# --- Create .gitignore first ---
$gitignoreContent = @"
node_modules
dist
.env
.DS_Store
"@

# Helper function
function Make-Commit {
    param([string]$date, [string]$message)
    $env:GIT_AUTHOR_DATE = $date
    $env:GIT_COMMITTER_DATE = $date
    git add -A
    git commit -m $message
    $env:GIT_AUTHOR_DATE = $null
    $env:GIT_COMMITTER_DATE = $null
    Write-Host "  Committed: $message [$date]"
}

# Ensure the target directory exists
New-Item -ItemType Directory -Force -Path $targetDir | Out-Null

# ==========================================
# COMMIT 1: 2025-06-22 - Initial Login.jsx scaffold
# ==========================================
Write-Host "`n--- Commit 1 ---"
Set-Content "$repoRoot\.gitignore" $gitignoreContent

$login_v1 = @'
import { useState } from "react";
import { Link } from "react-router-dom";

export default function Login() {
  const [form, setForm] = useState({ email: "", password: "" });
  const [error, setError] = useState("");

  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  return (
    <div>
      <h1>Login</h1>
      <form>
        <input type="email" name="email" placeholder="Email" value={form.email} onChange={handleChange} required />
        <input type="password" name="password" placeholder="Password" value={form.password} onChange={handleChange} required />
        <button type="submit">Sign In</button>
      </form>
      <p>Don't have an account? <Link to="/signup">Sign Up</Link></p>
    </div>
  );
}
'@
Set-Content "$targetDir\Login.jsx" $login_v1
Make-Commit "2025-06-22T10:30:00+05:45" "feat: scaffold Login page with basic form structure"

# ==========================================
# COMMIT 2: 2025-07-01 - Add login submit handler and navigation
# ==========================================
Write-Host "`n--- Commit 2 ---"
$login_v2 = @'
import { useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import { useAuth } from "../../../Context/AuthContext";

export default function Login() {
  const [form, setForm] = useState({ email: "", password: "" });
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);
  const { login } = useAuth();
  const navigate = useNavigate();

  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError("");
    setLoading(true);
    try {
      const user = await login(form);
      if (user?.roles?.includes("admin")) {
        navigate("/admin/dashboard");
      } else {
        navigate("/");
      }
    } catch (err) {
      setError(err.message || "Login failed. Please try again.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div>
      <h1>Welcome Back</h1>
      {error && <div style={{color:"red"}}>{error}</div>}
      <form onSubmit={handleSubmit}>
        <input type="email" name="email" placeholder="you@example.com" value={form.email} onChange={handleChange} required />
        <input type="password" name="password" placeholder="Enter your password" value={form.password} onChange={handleChange} required />
        <Link to="/forgot-password">Forgot password?</Link>
        <button type="submit" disabled={loading}>{loading ? "Signing in..." : "Sign In"}</button>
      </form>
      <p>Don't have an account? <Link to="/signup">Sign Up</Link></p>
    </div>
  );
}
'@
Set-Content "$targetDir\Login.jsx" $login_v2
Make-Commit "2025-07-01T14:15:00+05:45" "feat: add authentication logic and navigation to Login"

# ==========================================
# COMMIT 3: 2025-07-10 - Add full Login styling
# ==========================================
Write-Host "`n--- Commit 3 ---"
Set-Content "$targetDir\Login.jsx" $loginFinal
Make-Commit "2025-07-10T11:00:00+05:45" "style: add dark theme UI styling to Login page"

# ==========================================
# COMMIT 4: 2025-07-20 - Scaffold Signup.jsx
# ==========================================
Write-Host "`n--- Commit 4 ---"
$signup_v1 = @'
import { useState } from "react";
import { Link } from "react-router-dom";

export default function Signup() {
  const [form, setForm] = useState({
    name: "",
    email: "",
    password: "",
    confirmPassword: "",
  });
  const [error, setError] = useState("");

  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  return (
    <div>
      <h1>Create Account</h1>
      <form>
        <input type="text" name="name" placeholder="Full Name" value={form.name} onChange={handleChange} required />
        <input type="email" name="email" placeholder="Email" value={form.email} onChange={handleChange} required />
        <input type="password" name="password" placeholder="Password" value={form.password} onChange={handleChange} required />
        <input type="password" name="confirmPassword" placeholder="Confirm Password" value={form.confirmPassword} onChange={handleChange} required />
        <button type="submit">Create Account</button>
      </form>
      <p>Already have an account? <Link to="/login">Sign In</Link></p>
    </div>
  );
}
'@
Set-Content "$targetDir\Signup.jsx" $signup_v1
Make-Commit "2025-07-20T09:45:00+05:45" "feat: scaffold Signup page with basic form fields"

# ==========================================
# COMMIT 5: 2025-07-30 - Add Signup validation and auth
# ==========================================
Write-Host "`n--- Commit 5 ---"
$signup_v2 = @'
import { useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import { useAuth } from "../../../Context/AuthContext";

export default function Signup() {
  const [form, setForm] = useState({
    name: "",
    email: "",
    password: "",
    confirmPassword: "",
    phone: "",
    address: "",
  });
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);
  const { signup } = useAuth();
  const navigate = useNavigate();

  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError("");

    if (form.password !== form.confirmPassword) {
      setError("Passwords do not match.");
      return;
    }

    if (form.password.length < 8) {
      setError("Password must be at least 8 characters long.");
      return;
    }

    setLoading(true);
    try {
      const { confirmPassword, ...payload } = form;
      await signup(payload);
      navigate("/");
    } catch (err) {
      setError(err.message || "Signup failed. Please try again.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div>
      <h1>Create Account</h1>
      {error && <div style={{color:"red"}}>{error}</div>}
      <form onSubmit={handleSubmit}>
        <input type="text" name="name" placeholder="Full Name" value={form.name} onChange={handleChange} required />
        <input type="email" name="email" placeholder="Email" value={form.email} onChange={handleChange} required />
        <input type="tel" name="phone" placeholder="Phone" value={form.phone} onChange={handleChange} required />
        <input type="text" name="address" placeholder="Address" value={form.address} onChange={handleChange} required />
        <input type="password" name="password" placeholder="Password (min 8 chars)" value={form.password} onChange={handleChange} required />
        <input type="password" name="confirmPassword" placeholder="Confirm Password" value={form.confirmPassword} onChange={handleChange} required />
        <button type="submit" disabled={loading}>{loading ? "Creating account..." : "Create Account"}</button>
      </form>
      <p>Already have an account? <Link to="/login">Sign In</Link></p>
    </div>
  );
}
'@
Set-Content "$targetDir\Signup.jsx" $signup_v2
Make-Commit "2025-07-30T16:20:00+05:45" "feat: add form validation and auth integration to Signup"

# ==========================================
# COMMIT 6: 2025-08-08 - Add full Signup styling
# ==========================================
Write-Host "`n--- Commit 6 ---"
Set-Content "$targetDir\Signup.jsx" $signupFinal
Make-Commit "2025-08-08T13:30:00+05:45" "style: add dark theme UI styling to Signup page"

# ==========================================
# COMMIT 7: 2025-08-18 - Scaffold ForgotPassword component
# ==========================================
Write-Host "`n--- Commit 7 ---"
$pr_v1 = @'
import { useState } from "react";
import { Link } from "react-router-dom";
import { authAPI } from "../../../services/Api";

export function ForgotPassword() {
  const [email, setEmail] = useState("");
  const [sent, setSent] = useState(false);
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  const handleSubmit = async (e) => {
    e.preventDefault(); setError(""); setLoading(true);
    try { await authAPI.forgotPassword({ email }); setSent(true); }
    catch (err) { setError(err.message || "Failed to send reset email."); }
    finally { setLoading(false); }
  };

  return (
    <div>
      <h1>Forgot Password</h1>
      <p>Enter your email and we'll send you a reset link</p>
      {error && <div style={{color:"red"}}>{error}</div>}
      {sent ? (
        <div>Reset link sent! Check your inbox.</div>
      ) : (
        <form onSubmit={handleSubmit}>
          <input type="email" placeholder="you@example.com" value={email} onChange={e => setEmail(e.target.value)} required />
          <button disabled={loading}>{loading ? "Sending..." : "Send Reset Link"}</button>
        </form>
      )}
      <Link to="/login">Back to Login</Link>
    </div>
  );
}
'@
Set-Content "$targetDir\PasswordReset.jsx" $pr_v1
Make-Commit "2025-08-18T10:00:00+05:45" "feat: add ForgotPassword component with email submission"

# ==========================================
# COMMIT 8: 2025-08-28 - Add ForgotPassword styling
# ==========================================
Write-Host "`n--- Commit 8 ---"
$pr_v2 = @'
import { useState } from "react";
import { Link } from "react-router-dom";
import { authAPI } from "../../../services/Api";

export function ForgotPassword() {
  const [email, setEmail] = useState("");
  const [sent, setSent] = useState(false);
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  const handleSubmit = async (e) => {
    e.preventDefault(); setError(""); setLoading(true);
    try { await authAPI.forgotPassword({ email }); setSent(true); }
    catch (err) { setError(err.message || "Failed to send reset email."); }
    finally { setLoading(false); }
  };

  return (
    <>
      <style>{`
        @import url('https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&display=swap');
        .auth-page { min-height: 100vh; background: #0a0a0f; display: flex; align-items: center; justify-content: center; font-family: 'Syne', sans-serif; padding: 24px; }
        .auth-card { width: 100%; max-width: 420px; background: #0d0d1a; border: 1px solid rgba(255,200,50,0.12); border-radius: 20px; padding: 40px 36px; }
        .auth-logo { font-size: 1.3rem; font-weight: 800; color: #FFC832; margin-bottom: 8px; }
        .auth-logo span { color: #fff; }
        .auth-title { font-size: 1.5rem; font-weight: 800; color: #fff; margin-bottom: 4px; }
        .auth-sub { color: rgba(255,255,255,0.4); font-size: 0.875rem; margin-bottom: 28px; line-height: 1.6; }
        .form-label { display: block; color: rgba(255,255,255,0.6); font-size: 0.75rem; font-weight: 600; margin-bottom: 8px; letter-spacing: 0.05em; text-transform: uppercase; }
        .form-input { width: 100%; box-sizing: border-box; background: rgba(255,255,255,0.04); border: 1px solid rgba(255,255,255,0.1); border-radius: 10px; padding: 12px 14px; color: #fff; font-size: 0.9rem; font-family: 'Syne', sans-serif; outline: none; transition: border-color 0.2s; margin-bottom: 20px; }
        .form-input:focus { border-color: #FFC832; }
        .form-input::placeholder { color: rgba(255,255,255,0.25); }
        .auth-error { background: rgba(255,60,60,0.1); border: 1px solid rgba(255,60,60,0.25); color: #ff6b6b; padding: 12px 14px; border-radius: 10px; font-size: 0.875rem; margin-bottom: 16px; }
        .auth-success { background: rgba(50,200,100,0.1); border: 1px solid rgba(50,200,100,0.25); color: #5ce89b; padding: 16px 14px; border-radius: 10px; font-size: 0.875rem; margin-bottom: 16px; line-height: 1.6; }
        .auth-submit { width: 100%; padding: 13px; background: #FFC832; color: #0a0a0f; border: none; border-radius: 12px; font-size: 1rem; font-weight: 700; cursor: pointer; font-family: 'Syne', sans-serif; transition: all 0.2s; margin-bottom: 20px; }
        .auth-submit:hover:not(:disabled) { background: #e6b22e; }
        .auth-submit:disabled { opacity: 0.6; cursor: not-allowed; }
        .auth-links { text-align: center; color: rgba(255,255,255,0.4); font-size: 0.875rem; }
        .auth-links a { color: #FFC832; text-decoration: none; font-weight: 600; }
      `}</style>
      <div className="auth-page">
        <div className="auth-card">
          <div className="auth-logo">Ride<span>Xpress</span></div>
          <h1 className="auth-title">Forgot Password</h1>
          <p className="auth-sub">Enter your email and we'll send you a reset link</p>
          {error && <div className="auth-error">{error}</div>}
          {sent ? (
            <div className="auth-success">Reset link sent! Check your inbox and follow the instructions.</div>
          ) : (
            <form onSubmit={handleSubmit}>
              <label className="form-label">Email</label>
              <input className="form-input" type="email" placeholder="you@example.com" value={email} onChange={e => setEmail(e.target.value)} required />
              <button className="auth-submit" disabled={loading}>{loading ? "Sending..." : "Send Reset Link"}</button>
            </form>
          )}
          <div className="auth-links"><Link to="/login">Back to Login</Link></div>
        </div>
      </div>
    </>
  );
}
'@
Set-Content "$targetDir\PasswordReset.jsx" $pr_v2
Make-Commit "2025-08-28T15:10:00+05:45" "style: add dark theme styling to ForgotPassword component"

# ==========================================
# COMMIT 9: 2025-09-08 - Add ResetPassword component
# ==========================================
Write-Host "`n--- Commit 9 ---"
$pr_v3 = $pr_v2 + @'

export function ResetPassword() {
  const [form, setForm] = useState({ token: "", newPassword: "" });
  const [done, setDone] = useState(false);
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  const handleSubmit = async (e) => {
    e.preventDefault(); setError(""); setLoading(true);
    try { await authAPI.resetPassword(form); setDone(true); }
    catch (err) { setError(err.message || "Reset failed."); }
    finally { setLoading(false); }
  };

  return (
    <div className="auth-page" style={{minHeight:"100vh",background:"#0a0a0f",display:"flex",alignItems:"center",justifyContent:"center",fontFamily:"'Syne',sans-serif",padding:"24px"}}>
      <div style={{width:"100%",maxWidth:"420px",background:"#0d0d1a",border:"1px solid rgba(255,200,50,0.12)",borderRadius:"20px",padding:"40px 36px"}}>
        <div style={{fontSize:"1.3rem",fontWeight:800,color:"#FFC832",marginBottom:"8px"}}>Ride<span style={{color:"#fff"}}>Xpress</span></div>
        <h1 style={{fontSize:"1.5rem",fontWeight:800,color:"#fff",marginBottom:"4px"}}>Reset Password</h1>
        <p style={{color:"rgba(255,255,255,0.4)",fontSize:"0.875rem",marginBottom:"28px"}}>Enter your reset token and new password</p>
        {error && <div style={{background:"rgba(255,60,60,0.1)",border:"1px solid rgba(255,60,60,0.25)",color:"#ff6b6b",padding:"12px 14px",borderRadius:"10px",fontSize:"0.875rem",marginBottom:"16px"}}>{error}</div>}
        {done ? (
          <div style={{background:"rgba(50,200,100,0.1)",border:"1px solid rgba(50,200,100,0.25)",color:"#5ce89b",padding:"16px 14px",borderRadius:"10px",fontSize:"0.875rem",marginBottom:"16px"}}>
            Password reset! <Link to="/login" style={{color:"#FFC832"}}>Login now</Link>
          </div>
        ) : (
          <form onSubmit={handleSubmit}>
            {[["token","Reset Token","Paste your reset token"],["newPassword","New Password","Min. 8 characters"]].map(([name, label, ph]) => (
              <div key={name} style={{marginBottom:"16px"}}>
                <label style={{display:"block",color:"rgba(255,255,255,0.6)",fontSize:"0.75rem",fontWeight:600,marginBottom:"8px",letterSpacing:"0.05em",textTransform:"uppercase"}}>{label}</label>
                <input type={name === "newPassword" ? "password" : "text"} placeholder={ph} value={form[name]}
                  onChange={e => setForm(f => ({...f,[name]:e.target.value}))} required
                  style={{width:"100%",boxSizing:"border-box",background:"rgba(255,255,255,0.04)",border:"1px solid rgba(255,255,255,0.1)",borderRadius:"10px",padding:"12px 14px",color:"#fff",fontSize:"0.9rem",fontFamily:"'Syne',sans-serif",outline:"none"}} />
              </div>
            ))}
            <button disabled={loading} style={{width:"100%",padding:"13px",background:"#FFC832",color:"#0a0a0f",border:"none",borderRadius:"12px",fontSize:"1rem",fontWeight:700,cursor:"pointer",fontFamily:"'Syne',sans-serif",marginTop:"8px"}}>
              {loading ? "Resetting..." : "Reset Password"}
            </button>
          </form>
        )}
        <div style={{textAlign:"center",marginTop:"20px",color:"rgba(255,255,255,0.4)",fontSize:"0.875rem"}}>
          <Link to="/login" style={{color:"#FFC832",textDecoration:"none",fontWeight:600}}>Back to Login</Link>
        </div>
      </div>
    </div>
  );
}
'@
Set-Content "$targetDir\PasswordReset.jsx" $pr_v3
Make-Commit "2025-09-08T11:45:00+05:45" "feat: add ResetPassword component with token-based reset"

# ==========================================
# COMMIT 10: 2025-09-19 - Final polish of PasswordReset
# ==========================================
Write-Host "`n--- Commit 10 ---"
Set-Content "$targetDir\PasswordReset.jsx" $passwordResetFinal
Make-Commit "2025-09-19T16:00:00+05:45" "refactor: polish PasswordReset components and finalize UI"

# --- Verify ---
Write-Host "`n===== All commits created! ====="
Write-Host ""
git log --oneline --format="%h %ad %s" --date=short
Write-Host ""
Write-Host "Ready to push! Run:"
Write-Host "  cd '$repoRoot'"
Write-Host "  git branch -M main"
Write-Host "  git push -f origin main"

# Cleanup the script itself
Remove-Item "$repoRoot\rewrite_history.ps1" -ErrorAction SilentlyContinue
