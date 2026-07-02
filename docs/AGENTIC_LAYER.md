# Agentic Layer

## Risk Classification

### Low Risk — Auto-execute
- `triz_analysis.generate` — call OpenAI, parse, store on form submit
- `patentability_check.score` — score 5 criteria from AI response + rules
- `activity.log` — write activity row on any state change

### Medium Risk — Light Approval (reviewer confirms)
- `disclosure.status_change` — move status (e.g. Draft → Ready for Patent Agent); reviewer clicks confirm
- `triz_analysis.regenerate` — re-run AI after reviewer edits form data

### High Risk — Always Approval
- `stripe.checkout.create` — server-side only; user initiates, Stripe handles; never auto-triggered by agent

### Critical — Human Only
- `disclosure.delete` — permanent delete; no agent action
- `stripe.refund` — manual via Stripe dashboard
- Any external filing or legal submission

## Named Tools (v1)
- `generate_triz_analysis(disclosure_id)` — reads disclosure, calls OpenAI, writes triz_analyses row
- `score_patentability(disclosure_id)` — reads triz_analyses + disclosure, writes 5 patentability_checks rows
- `log_activity(disclosure_id, action, actor, detail)` — writes activities row

## Audit Log Fields
`id`, `disclosure_id`, `action`, `actor`, `detail (jsonb)`, `created_at`

## v1 vs Later
- **v1:** tools fire on form submit only; no autonomous re-runs
- **Later:** scheduled re-score when reviewer edits fields; webhook-triggered re-analysis on new prior art
