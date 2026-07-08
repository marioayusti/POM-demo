// MODERN FE — React SPA. Everything the legacy ERB did differently:
//   * route is /auth/sign-in (was /login)
//   * selectors are data-testid attributes (were Rails-generated ids)
//   * button says "Sign in" (was "Log in")
//   * success feedback is a toast (was an inline banner)
import { useState } from 'react';
import { useAuth } from '../hooks/useAuth';
import { Toast } from '../components/Toast';

export function LoginPage() {
  const { signIn, toast } = useAuth();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');

  return (
    <main className="auth-card">
      <h1>ClinicPad</h1>

      <input
        data-testid="email-input"
        type="email"
        placeholder="you@clinic.com"
        value={email}
        onChange={(e) => setEmail(e.target.value)}
      />
      <input
        data-testid="password-input"
        type="password"
        placeholder="Password"
        value={password}
        onChange={(e) => setPassword(e.target.value)}
      />

      <button data-testid="sign-in-button" onClick={() => signIn(email, password)}>
        Sign in
      </button>

      {toast && <Toast testId="toast-success" message={`Welcome back, ${toast.name}`} />}
    </main>
  );
}
