# vibespec-prelaunch-baseline

Four read-only pre-launch checks for a SaaS built with Cursor, Lovable, Bolt, or v0:

1. Secrets in the client bundle or git history
2. Rate limits on login, password reset, OTP, email, and AI endpoints
3. Leftover `/setup`, `/admin`, seed, migration, and debug routes
4. Auth, permission, or config checks that fail open

This is a self-review aid for your own project. It is not a vulnerability scanner and not a penetration-testing tool. It does not connect to your app or database, does not score the project, and does not say whether the app is safe.

## Files

| File | What it is |
|---|---|
| [`PRELAUNCH-BASELINE.md`](PRELAUNCH-BASELINE.md) | The four baseline lines, same as the free `SPEC.md` on spec.kalvark.com, with notes on what to verify in staging. |
| [`AGENTS.md`](AGENTS.md) | A short read-only instruction for Cursor, Claude Code, Codex, or a Lovable/Bolt handoff. It asks the agent to list file and line evidence and not to edit code. |
| [`check-baseline.sh`](check-baseline.sh) | An optional local script that prints candidate file and line matches for you to read. |

## Run the optional script

From this folder, point the script at your project:

```bash
chmod +x check-baseline.sh
./check-baseline.sh /path/to/your/project
```

Or copy `check-baseline.sh` into your project and run `./check-baseline.sh` there.

The script uses `grep`, `find`, and `git` only. It stays on your machine, makes no network requests, and does not change files. It prints places to look. A listed line is not a confirmed problem, and an empty section is not proof that the area is fine.

Rate limits are not something a text search can confirm. The script includes a reminder to check those endpoints yourself.

## Ask a coding agent to list evidence

Copy `AGENTS.md` into your project root. Cursor, Claude Code, and Codex read that filename. For Lovable or Bolt, paste the instructions from `AGENTS.md` into chat and keep that pass read-only.

The agent should return file paths and line numbers for the four checks. Read the list yourself before changing anything.

## Free spec and optional kit

The free tool at [spec.kalvark.com](https://spec.kalvark.com/?lang=en&utm_source=github&utm_medium=readme) generates a `SPEC.md`, a `schema + RLS.sql` starter, and a 10-item pre-launch checklist, and the `SPEC.md` always includes these four baseline lines.

If you want the longer self-review, the optional US$9 Fix Kit has 55 checks, one prompt: paste one master prompt into your AI coding tool and get a read-only audit report that marks every check PASS, FAIL, N/A or NEEDS REVIEW, with evidence and fixes. It also includes RLS SQL you can run on staging and TypeScript guards for rate limits and webhooks.

Questions: spec@kalvark.com
