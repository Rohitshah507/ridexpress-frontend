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
