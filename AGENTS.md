# Read-only baseline review

Drop this file into the project root for Cursor, Claude Code, or Codex. For a Lovable or Bolt handoff, paste the instructions below into chat and keep this pass read-only.

Review this project against the four lines in `PRELAUNCH-BASELINE.md`. If that file is not in the project, use these four lines:

1. Secrets stay out of client bundles and git history; rotate any exposed key immediately and revoke unused old keys.
2. Add server-side rate limits to login, password reset, OTP, email, and AI endpoints.
3. Remove or enforce server-side auth on every `/setup`, `/admin`, seed, migration, and debug route (hiding UI links does not count).
4. Fail closed on auth, permission, or config errors—never swallow errors into an allow state.

## Rules

- Do not edit, create, or delete files.
- Do not change settings, environment variables, or database rows.
- Do not write a fix plan in this pass.
- For each area, cite file paths and line numbers. If you cannot see something from the code, say so instead of guessing.
- An empty result is not proof that an area is fine. Say what you looked at.

## What to list

1. **Secrets.** Places where `service_role`, `sk_live_`, or `whsec_` appears in source or built output, and secrets stored in a `NEXT_PUBLIC_` or `VITE_` variable. Note whether `.gitignore` ignores `.env`, `.env.local`, and `.env.production`, and whether git tracks any env file other than an example file.
2. **Rate limits.** Login, password reset, OTP, email, and AI endpoints. For each one, cite where a limit is enforced, or say that none is visible in the code. Note if the only limit is in the browser.
3. **Leftover routes.** Routes named or used for setup, admin, seed, migration, or debug, including routes not linked from the UI. For each one, cite whether the server checks authentication before doing work.
4. **Fail closed.** `catch` blocks, swallowed errors, and environment fallbacks inside sign-in, permission, plan, or config checks. For each one, quote what the code returns after the error.

## Output

Return four short lists, one per area, each item as `path:line` plus one sentence on what that line does. Do not change the code.
