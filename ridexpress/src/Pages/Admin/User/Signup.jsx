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

  const fields = [
    { name: "name", label: "Full Name", type: "text", placeholder: "John Doe" },
    { name: "email", label: "Email", type: "email", placeholder: "you@example.com" },
    { name: "phone", label: "Phone Number", type: "tel", placeholder: "+977 98XXXXXXXX" },
    { name: "address", label: "Address", type: "text", placeholder: "Kathmandu, Nepal" },
    { name: "password", label: "Password", type: "password", placeholder: "Min. 8 characters" },
    { name: "confirmPassword", label: "Confirm Password", type: "password", placeholder: "Re-enter your password" },
  ];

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
        .form-group { margin-bottom: 18px; }
        .form-label { display: block; color: rgba(255,255,255,0.6); font-size: 0.75rem; font-weight: 600; margin-bottom: 8px; letter-spacing: 0.05em; text-transform: uppercase; }
        .form-input { width: 100%; box-sizing: border-box; background: rgba(255,255,255,0.04); border: 1px solid rgba(255,255,255,0.1); border-radius: 10px; padding: 12px 14px; color: #fff; font-size: 0.9rem; font-family: 'Syne', sans-serif; outline: none; transition: border-color 0.2s; }
        .form-input:focus { border-color: #FFC832; }
        .form-input::placeholder { color: rgba(255,255,255,0.25); }
        .auth-error { background: rgba(255,60,60,0.1); border: 1px solid rgba(255,60,60,0.25); color: #ff6b6b; padding: 12px 14px; border-radius: 10px; font-size: 0.875rem; margin-bottom: 16px; }
        .auth-submit { width: 100%; padding: 13px; background: #FFC832; color: #0a0a0f; border: none; border-radius: 12px; font-size: 1rem; font-weight: 700; cursor: pointer; font-family: 'Syne', sans-serif; transition: all 0.2s; margin-top: 8px; }
        .auth-submit:hover:not(:disabled) { background: #e6b22e; }
        .auth-submit:disabled { opacity: 0.6; cursor: not-allowed; }
        .auth-links { text-align: center; color: rgba(255,255,255,0.4); font-size: 0.875rem; margin-top: 24px; }
        .auth-links a { color: #FFC832; text-decoration: none; font-weight: 600; }
        .auth-links a:hover { text-decoration: underline; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }
        @media (max-width: 480px) { .form-row { grid-template-columns: 1fr; } }
      `}</style>
      <div className="auth-page">
        <div className="auth-card">
          <div className="auth-logo">Ride<span>Xpress</span></div>
          <h1 className="auth-title">Create Account</h1>
          <p className="auth-sub">Join RideXpress and start booking rides today</p>

          {error && <div className="auth-error">{error}</div>}

          <form onSubmit={handleSubmit}>
            {fields.map((field) => (
              <div className="form-group" key={field.name}>
                <label className="form-label">{field.label}</label>
                <input
                  className="form-input"
                  type={field.type}
                  name={field.name}
                  placeholder={field.placeholder}
                  value={form[field.name]}
                  onChange={handleChange}
                  required
                />
              </div>
            ))}

            <button className="auth-submit" type="submit" disabled={loading}>
              {loading ? "Creating account..." : "Create Account"}
            </button>
          </form>

          <div className="auth-links">
            Already have an account? <Link to="/login">Sign In</Link>
          </div>
        </div>
      </div>
    </>
  );
}

