# Data Model

## disclosures
| Field | Type | Notes |
|---|---|---|
| id | uuid PK | |
| user_id | uuid | nullable until lock-down |
| title | text | |
| engineer_name | text | |
| company | text | |
| department | text | |
| problem_statement | text | step 1 |
| current_solution | text | step 2 |
| proposed_fix | text | step 4 |
| status | text | draft / under_review / ready_for_agent / filed |
| reviewer_notes | text | |
| paid_access | boolean | set by Stripe webhook |
| created_at | timestamptz | |

## triz_analyses (1-to-1 with disclosure)
| Field | Type | Notes |
|---|---|---|
| disclosure_id | uuid FK | |
| improving_parameter | text | TRIZ #1–39 label |
| worsening_parameter | text | |
| contradiction_summary | text | user-written |
| triz_principles_suggested | text | **AI** value |
| triz_principles_suggested_source | text | e.g. openai/gpt-4o |
| triz_principles_suggested_confidence | numeric | 0–1 |
| triz_principles_suggested_review_status | text | unreviewed/reviewed |
| inventive_step_narrative | text | **AI** value |
| inventive_step_narrative_source | text | |
| inventive_step_narrative_confidence | numeric | |
| inventive_step_narrative_review_status | text | |
| raw_ai_response | text | full JSON blob |

## patentability_checks (5 rows per disclosure)
Criteria: `novelty`, `inventive_step`, `industrial_applicability`, `sufficient_disclosure`, `clarity_of_claims`
- `result` text — pass/fail/unclear — **AI+rule** field (+ source, confidence, review_status)
- `rationale` text — **AI** field (+ source, confidence, review_status)

## prior_art_notes
- `disclosure_id` FK, `url` text, `note` text, `added_by` text

## activities
- `disclosure_id` FK, `action` text, `actor` text, `detail` jsonb

## RLS
- All tables: permissive v1 policies (select true / all true) until Lock-down sprint replaces with `auth.uid() = user_id`.
