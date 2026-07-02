# Security

## Secret Handling
- `OPENAI_API_KEY` and `STRIPE_SECRET_KEY` stored in Vercel environment variables only — never referenced in any client-side file
- Stripe session created in `/api/stripe/checkout` server route; client receives only the redirect URL
- Supabase `service_role` key used only in server routes and Edge Functions; client uses `anon` key + RLS

## Permission Model (v1 → lock-down)
- **v1:** permissive RLS — all tables readable and writable by anyone (demo-safe, no real user data)
- **Lock-down sprint:** replace all policies with `auth.uid() = user_id`; seed demo rows get a fixed `demo` user_id exempt from isolation
- Reviewer actions gated by a `REVIEWER_SECRET` env-var header check on the status-change API route until full role system is built

## Approved Tools Rule
- Agent may only call the three named tools: `generate_triz_analysis`, `score_patentability`, `log_activity`
- No `run_any`, `send_any`, or raw SQL execution from agent context
- Every tool call writes an activity row — nothing executes silently

## Audit Principle
Every meaningful state change (status transition, AI regeneration, reviewer note) writes an `activities` row before the mutation commits. Deletes are human-only and not exposed in any agent path.
