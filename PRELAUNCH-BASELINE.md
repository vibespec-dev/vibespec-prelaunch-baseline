# Pre-launch baseline (always required)

These four lines match the "Pre-launch baseline (always required)" section that the free `SPEC.md` on spec.kalvark.com always includes.

1. Secrets stay out of client bundles and git history; rotate any exposed key immediately and revoke unused old keys.
2. Add server-side rate limits to login, password reset, OTP, email, and AI endpoints.
3. Remove or enforce server-side auth on every `/setup`, `/admin`, seed, migration, and debug route (hiding UI links does not count).
4. Fail closed on auth, permission, or config errors—never swallow errors into an allow state.

## What to verify in staging

### 1. Secrets

- Build the app, then search the build output and source for `service_role`, `sk_live_`, and `whsec_`, and for a secret stored in a `NEXT_PUBLIC_` or `VITE_` variable.
- Search git history as well. Deleting a line in the latest commit does not remove it from older commits.
- Confirm `.gitignore` ignores secret env files such as `.env`, `.env.local`, and `.env.production`. A tracked env file should be an example file with sample values only.
- If a real key was ever exposed, rotate or revoke it in the provider dashboard. Also revoke old keys the deployed app no longer uses.

### 2. Rate limits

- List the routes that sign people in, send a magic link, reset a password, verify an OTP, send email, or call a paid AI API.
- For each route, find where the limit is enforced: your server, the auth provider's settings, or only a disabled button in the browser. A browser limit does not count.
- Cap failed attempts per account or identifier (email, username, or phone), not only per IP address. Do the same for wrong OTP or reset codes, and limit how often a new code can be requested.
- If sign-in goes straight from the browser to the auth provider, use that provider's rate-limit settings for those endpoints.

### 3. Leftover setup, admin, and debug routes

- List page routes, API routes, server actions, and edge functions, including routes that are not linked from the UI.
- For every route whose name or purpose is setup, admin, seed, migration, or debug, check whether it still exists in the production build.
- Each remaining route should be removed, or it should require server-side authentication and the right role before it does any work. A hidden link, a client-side redirect, or a check that runs only in the browser does not count.

### 4. Fail closed

- Read `catch` blocks and error returns inside sign-in, session, role, plan, and config checks. Write down what the code returns after the error.
- If a failed lookup returns an empty value and the code treats that empty value as allowed, the check fails open.
- A missing required server secret should stop the operation. No environment variable should switch authentication off, and a missing secret should not fall back to a default.
- In staging, make the check fail on purpose: point staging at a wrong database URL, or remove one required server secret, then call the protected endpoint. The response should be 401, 403, or 500, with no protected data in the body.
