# Test Plan

## v1 Success Scenario (manual)

**Precondition:** App running, Supabase seeded, OpenAI key set, Stripe test-mode key set.

1. Navigate to `/disclosures` — assert 3 seeded disclosures visible, no login prompt
2. Click a seeded disclosure — assert TRIZ summary, 5 checklist rows, prior art links, activity feed all render
3. Click **New Disclosure** — assert Stripe paywall modal appears
4. Complete Stripe test checkout (card `4242 4242 4242 4242`) — assert redirect to `/disclosures/new`
5. Complete Step 1: enter title, name, company, department, problem statement — click Next
6. Complete Step 2: enter current solution — click Next
7. Complete Step 3: pick improving parameter (e.g. Reliability 27), worsening parameter (e.g. Ease of manufacture 32), enter contradiction summary — click Next
8. Complete Step 4: enter proposed fix — click **Submit**
9. Assert loading state shown during AI call
10. Assert redirect to `/disclosures/[new-id]`
11. Assert all 4 form fields visible in disclosure view
12. Assert TRIZ analysis block shows principles + narrative (or 'unreviewed' badge if AI failed)
13. Assert 5 patentability check rows present; `clarity_of_claims` = fail; checklist sorted fail first
14. Click **Print / Export** — assert print dialog opens with clean one-page layout

## Empty & Error Cases
- Submit form with missing required field → inline validation error on that step, no DB write
- OpenAI returns 500 → disclosure saved, all checks = unclear/unreviewed, retry button visible on detail page
- Stripe webhook fires twice → `paid_access` update is idempotent (no duplicate rows)
- Navigate to `/disclosures/nonexistent-id` → 404 page with 'Back to disclosures' link
- `/disclosures` with zero user-created rows → empty state card with 'Create your first disclosure' CTA

## Status Workflow
- On detail page, change status dropdown from `draft` to `under_review` → assert DB updated, activity row written, badge colour changes
- Add prior art link → assert row appears in list
- Delete prior art link → assert row removed
- Save reviewer note → assert note persists on page reload
