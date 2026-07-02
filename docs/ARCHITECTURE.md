# Architecture

## Stack
- **Frontend:** Next.js 14 (App Router) on Vercel
- **Database + Auth:** Supabase (Postgres, RLS, Auth, Edge Functions)
- **AI:** OpenAI GPT-4o via server-side API route (key never in client)
- **Payments:** Stripe Checkout (server-side session creation)
- **PDF:** `react-to-print` or `@react-pdf/renderer` for disclosure export

## Now vs Later
**Now:** intake form, TRIZ AI call, checklist scoring, disclosure view, status workflow, Stripe gate, demo-public pages
**Later:** auth + per-user isolation, reviewer dashboard, prior art link enrichment, email notifications

## Key User Action — Step by Step
1. Engineer lands on `/disclosures` — sees demo disclosures, no login required
2. Clicks **New Disclosure** → Stripe Checkout → pays → returns to form
3. Fills 4-step guided form; Step 3 picks improving + worsening TRIZ parameters
4. Submits → Next.js API route sends structured prompt to OpenAI
5. Response parsed into `triz_analyses` row (value + source + confidence + review_status)
6. Rule-based scorer writes 5 `patentability_checks` rows; AI fills rationale fields
7. `disclosures` row written with status = `draft`; activity row logged
8. Redirect to `/disclosures/[id]` — shows one-page disclosure + checklist

## Layer Plan
1. **Data first** — schema + seed; all pages render from DB
2. **App logic** — form, status transitions, activity log; core works with AI mocked
3. **Intelligence on top** — TRIZ prompt + checklist AI rationale added last; fallback to 'unreviewed' if AI fails
