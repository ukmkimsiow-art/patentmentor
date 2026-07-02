# Intelligence Layer

## Messy Input
Free-text problem description + chosen TRIZ parameter labels + free-text proposed fix. Engineers rarely use precise technical language.

## Auto-Structure Schema (sent to OpenAI)
```json
{
  "improving_parameter": "Reliability (27)",
  "worsening_parameter": "Ease of manufacture (32)",
  "problem": "Press-fit connectors loosen under vibration...",
  "current_solution": "Potting compound...",
  "proposed_fix": "Micro-barb geometry..."
}
```

## Response Schema (stored)
```json
{
  "triz_principles_suggested": "Principle 4 (Asymmetry), Principle 10 (Prior Action)",
  "inventive_step_narrative": "The micro-barb geometry inverts the conventional deformation target...",
  "patentability": {
    "novelty": {"result": "unclear", "rationale": "..."},
    "inventive_step": {"result": "pass", "rationale": "..."},
    "industrial_applicability": {"result": "pass", "rationale": "..."},
    "sufficient_disclosure": {"result": "unclear", "rationale": "..."},
    "clarity_of_claims": {"result": "fail", "rationale": "No claims drafted yet."}
  }
}
```

## Scoring Rules (v1 — rule-based baseline)
- `clarity_of_claims` → always **fail** at intake (no claims written yet)
- `industrial_applicability` → **pass** if company + product context provided
- `novelty`, `inventive_step`, `sufficient_disclosure` → AI-scored, confidence stored

## What Gets Ranked
- Checklist shows criteria sorted: fail → unclear → pass (highest risk first)
- Disclosure list sorted by status recency + unreviewed AI fields flagged

## v1 vs Later
- **v1:** single OpenAI call on form submit; rule-based baseline ensures core works if AI fails
- **Later:** re-run analysis after reviewer edits; prior art API enrichment; confidence threshold alerts
