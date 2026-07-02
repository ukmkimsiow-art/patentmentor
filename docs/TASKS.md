# Tasks & Sprints

## Sprint 1 — DB, schema, seed, demo shell
**Goal:** App renders real data without login. Nothing is a dead screen.

- [ ] Run migration SQL in Supabase (all 5 tables + RLS + seed rows)
- [ ] `/disclosures` list page: title, engineer, company, status badge, created date
- [ ] `/disclosures/[id]` detail page: disclosure fields + TRIZ summary + checklist (pass/fail/unclear badges)
- [ ] Prior art links list on detail page
- [ ] Activity feed on detail page
- [ ] Empty state on list (no disclosures yet)
- [ ] Loading skeletons + error boundary on both pages

**DoD:** Seeded disclosures visible at `/disclosures` and `/disclosures/[id]` with no login. All fields render. No console errors.

---

## Sprint 2 — Core engine: guided intake → AI → output ✦ v1 functional
**Goal:** A real engineer can complete a disclosure end-to-end. Core engine works.

- [ ] `/disclosures/new` — 4-step form with progress indicator
  - Step 1: title, engineer name, company, department, problem statement
  - Step 2: current solution
  - Step 3: improving parameter picker (39 TRIZ params), worsening parameter picker, contradiction summary
  - Step 4: proposed fix
- [ ] Submit → `/api/disclosures/create`: write `disclosures` row, call `generate_triz_analysis`, call `score_patentability`, log activity
- [ ] OpenAI prompt structured per INTELLIGENCE_LAYER.md; parse JSON response; store all AI fields with source + confidence
- [ ] Graceful AI failure: save disclosure row with all checklist items set to `unclear` / `unreviewed`; show retry button
- [ ] Redirect to `/disclosures/[id]` — one-page disclosure view with print button
- [ ] Checklist sorted fail → unclear → pass
- [ ] All buttons persist real data; no seed-data-only screens

**DoD:** Form submits, AI fires, disclosure + TRIZ + 5 checklist rows exist in DB, detail page reflects them. Retry works on AI failure.

---

## Sprint 3 — Status workflow + reviewer actions
**Goal:** Reviewer can move disclosures through the pipeline and leave notes.

- [ ] Status dropdown on `/disclosures/[id]` (reviewer view) → writes status + logs activity
- [ ] Reviewer notes textarea → saves to `disclosures.reviewer_notes`
- [ ] Add prior art link form → writes `prior_art_notes` row
- [ ] Delete prior art link
- [ ] Activity feed live-updates on status change + note save
- [ ] Status badge colors: draft=grey, under_review=amber, ready_for_agent=blue, filed=green

**DoD:** Status changes persist and appear in activity feed. Reviewer notes save. Prior art links add/delete.

---

## Sprint 4 — Stripe checkout + paid-tier gate
**Goal:** Tool can charge from day one.

- [ ] `POST /api/stripe/checkout` — create Checkout session server-side (secret key never in client)
- [ ] Free users see demo disclosures + upgrade prompt; 'New Disclosure' button shows paywall modal
- [ ] Stripe webhook `POST /api/stripe/webhook` → set `paid_access = true` on disclosure or session record
- [ ] Success page `/payment/success` and cancel page `/payment/cancel`
- [ ] Upgrade prompt copy: "Unlock your first disclosure — £X one-time"

**DoD:** Full Stripe test-mode checkout flow works. Webhook sets paid flag. New Disclosure form inaccessible without paid flag.

---

## Sprint 5 — Lock it down (auth + per-user RLS)
**Goal:** Real engineer data is private. No cross-user data leakage.

- [ ] Enable Supabase Auth (email/password + magic link)
- [ ] Sign-up / login pages; redirect anon 'New Disclosure' to sign-up
- [ ] On disclosure create, set `user_id = auth.uid()`
- [ ] Replace all v1 permissive RLS policies with `auth.uid() = user_id` (read + write)
- [ ] Seed demo rows assigned to a fixed `demo` UUID; public read policy for demo rows only
- [ ] Engineer profile page: name, company, department (pre-fill form)
- [ ] Email on status change via Supabase Edge Function + Resend

**DoD:** Logged-in engineer sees only their disclosures. Demo rows visible to all. No data leakage between accounts.

---

## Gantt (sprint → week)
```
Week 1: Sprint 1 (DB + shell) + Sprint 2 (core engine) ← v1 functional
Week 2: Sprint 3 (status workflow) + Sprint 4 (Stripe)
Week 3: Sprint 5 (auth + lock-down)
```
