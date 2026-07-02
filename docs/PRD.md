# PatentMentor — Product Requirements

## Problem
R&D engineers have raw ideas but cannot articulate an inventive step, do not know if the idea is novel, and regularly fall into premature disclosure traps. They either skip the disclosure entirely or write something a patent agent has to rewrite from scratch.

## Target User
R&D / process engineers at SME and mid-size manufacturing or electronics companies. No IP training. Currently zero structured disclosure process.

## Core Objects
- **Disclosure** — one per invention idea; tracks engineer, company, department, status
- **TRIZ Analysis** — improving/worsening parameter pair + suggested inventive principles + narrative, AI-generated
- **Patentability Check** — one row per criterion (novelty, inventive step, industrial applicability, sufficient disclosure, clarity of claims) per disclosure; result: pass / fail / unclear
- **Prior Art Note** — user-added URL + comment per disclosure
- **Activity** — audit log of status changes and reviewer actions

## MVP Must-Haves
- [ ] Guided 4-step intake form (problem → current solution → contradiction → proposed fix)
- [ ] TRIZ parameter picker (39 parameters) on contradiction step
- [ ] AI analysis call → structured TRIZ output stored with source + confidence
- [ ] Auto-scored 5-criteria patentability checklist per disclosure
- [ ] One-page structured disclosure view (print/PDF-ready)
- [ ] Status workflow: Draft → Under Review → Ready for Patent Agent → Filed
- [ ] Public demo mode — disclosures viewable without login
- [ ] Stripe checkout to gate 'New Disclosure' creation behind paid access

## Non-Goals (v1)
Automated prior art search, AI claims drafting, multi-jurisdiction rules, e-filing, multi-tenant accounts, patent agent marketplace.

## Success Criterion
One real engineer completes the 4-step form without hand-holding; the resulting disclosure + checklist is something the reviewer would accept as a first-draft submission — not require a rewrite.
