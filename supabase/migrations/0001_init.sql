create table if not exists disclosures (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  title text not null,
  engineer_name text,
  company text,
  department text,
  problem_statement text,
  current_solution text,
  proposed_fix text,
  status text not null default 'draft',
  reviewer_notes text,
  paid_access boolean not null default false,
  created_at timestamptz not null default now()
);

alter table disclosures enable row level security;
drop policy if exists "disclosures_v1_read" on disclosures;
create policy "disclosures_v1_read" on disclosures for select using (true);
drop policy if exists "disclosures_v1_write" on disclosures;
create policy "disclosures_v1_write" on disclosures for all using (true) with check (true);

create table if not exists triz_analyses (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  disclosure_id uuid references disclosures(id) on delete cascade,
  improving_parameter text,
  worsening_parameter text,
  contradiction_summary text,
  triz_principles_suggested text,
  triz_principles_suggested_source text,
  triz_principles_suggested_confidence numeric,
  triz_principles_suggested_review_status text default 'unreviewed',
  inventive_step_narrative text,
  inventive_step_narrative_source text,
  inventive_step_narrative_confidence numeric,
  inventive_step_narrative_review_status text default 'unreviewed',
  raw_ai_response text,
  created_at timestamptz not null default now()
);

alter table triz_analyses enable row level security;
drop policy if exists "triz_analyses_v1_read" on triz_analyses;
create policy "triz_analyses_v1_read" on triz_analyses for select using (true);
drop policy if exists "triz_analyses_v1_write" on triz_analyses;
create policy "triz_analyses_v1_write" on triz_analyses for all using (true) with check (true);

create table if not exists patentability_checks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  disclosure_id uuid references disclosures(id) on delete cascade,
  criterion text not null,
  result text not null default 'unclear',
  result_source text,
  result_confidence numeric,
  result_review_status text default 'unreviewed',
  rationale text,
  rationale_source text,
  rationale_confidence numeric,
  rationale_review_status text default 'unreviewed',
  created_at timestamptz not null default now()
);

alter table patentability_checks enable row level security;
drop policy if exists "patentability_checks_v1_read" on patentability_checks;
create policy "patentability_checks_v1_read" on patentability_checks for select using (true);
drop policy if exists "patentability_checks_v1_write" on patentability_checks;
create policy "patentability_checks_v1_write" on patentability_checks for all using (true) with check (true);

create table if not exists prior_art_notes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  disclosure_id uuid references disclosures(id) on delete cascade,
  url text,
  note text,
  added_by text,
  created_at timestamptz not null default now()
);

alter table prior_art_notes enable row level security;
drop policy if exists "prior_art_notes_v1_read" on prior_art_notes;
create policy "prior_art_notes_v1_read" on prior_art_notes for select using (true);
drop policy if exists "prior_art_notes_v1_write" on prior_art_notes;
create policy "prior_art_notes_v1_write" on prior_art_notes for all using (true) with check (true);

create table if not exists activities (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  disclosure_id uuid references disclosures(id) on delete cascade,
  action text not null,
  actor text,
  detail jsonb,
  created_at timestamptz not null default now()
);

alter table activities enable row level security;
drop policy if exists "activities_v1_read" on activities;
create policy "activities_v1_read" on activities for select using (true);
drop policy if exists "activities_v1_write" on activities;
create policy "activities_v1_write" on activities for all using (true) with check (true);

insert into disclosures (id, title, engineer_name, company, department, problem_statement, current_solution, proposed_fix, status, paid_access) values
(
  'a1b2c3d4-0001-0001-0001-000000000001',
  'Low-friction press-fit connector for high-vibration PCB assemblies',
  'Mei Lin Tan',
  'Voltrix Electronics Sdn Bhd',
  'PCB Assembly',
  'Press-fit connectors loosen under sustained vibration above 15 Hz, causing intermittent open circuits in motor-drive assemblies.',
  'Potting compound applied after assembly — permanent, prevents rework, adds 3 min/unit.',
  'Micro-barb geometry on the pin shank that plastically deforms the plated through-hole wall on insertion, creating a mechanical lock without adhesive.',
  'under_review',
  true
),
(
  'a1b2c3d4-0002-0002-0002-000000000002',
  'Self-sealing hydraulic quick-disconnect for field-replaceable modules',
  'Raj Nair',
  'Precision Hydraulics Sdn Bhd',
  'Fluid Systems R&D',
  'Field replacement of hydraulic modules causes 50–80 ml oil spillage per swap, creating safety and environmental compliance issues.',
  'Technicians use absorbent mats and a two-person procedure; adds 8 min and a PPE step.',
  'Spring-loaded dual-face seal that closes both ports simultaneously on disconnect, actuated by the same cam that releases the locking collar.',
  'draft',
  false
),
(
  'a1b2c3d4-0003-0003-0003-000000000003',
  'Adaptive thermal pad with phase-change layer for EV battery modules',
  'Suraya Binti Ismail',
  'AutoTech Components Sdn Bhd',
  'Thermal Management',
  'Standard silicone thermal pads compress unevenly across battery cell arrays, leaving air gaps that raise cell delta-T above 4°C — accelerating degradation.',
  'Thicker pads with higher compression force — increases stack weight by 12% and risks cell casing deformation.',
  'Encapsulate a microencapsulated phase-change material layer between two perforated silicone sheets; the PCM flows under compression to fill voids without excess force.',
  'ready_for_agent',
  true
);

insert into triz_analyses (disclosure_id, improving_parameter, worsening_parameter, contradiction_summary, triz_principles_suggested, triz_principles_suggested_source, triz_principles_suggested_confidence, triz_principles_suggested_review_status, inventive_step_narrative, inventive_step_narrative_source, inventive_step_narrative_confidence, inventive_step_narrative_review_status) values
(
  'a1b2c3d4-0001-0001-0001-000000000001',
  'Reliability (27)',
  'Ease of manufacture (32)',
  'Improving vibration resistance requires tighter mechanical engagement, but tighter engagement worsens insertion force and manufacturability.',
  'Principle 4 (Asymmetry), Principle 10 (Prior Action), Principle 35 (Parameter Change)',
  'openai/gpt-4o',
  0.82,
  'unreviewed',
  'The micro-barb geometry introduces a deliberate asymmetry not present in prior press-fit art — the barbs deform the substrate rather than the pin, inverting the conventional approach and constituting a non-obvious step.',
  'openai/gpt-4o',
  0.78,
  'unreviewed'
),
(
  'a1b2c3d4-0003-0003-0003-000000000003',
  'Temperature uniformity (17)',
  'Weight of moving object (1)',
  'Achieving uniform thermal contact requires higher pressure or more material, both of which increase stack weight and risk mechanical damage.',
  'Principle 3 (Local Quality), Principle 31 (Porous Materials), Principle 36 (Phase Transition)',
  'openai/gpt-4o',
  0.87,
  'reviewed',
  'Using phase-change flow to self-fill voids under existing stack compression is not a straightforward application of known thermal interface art — the encapsulation + perforation combination is a non-obvious structural solution.',
  'openai/gpt-4o',
  0.84,
  'reviewed'
);

insert into patentability_checks (disclosure_id, criterion, result, result_source, result_confidence, result_review_status, rationale, rationale_source, rationale_confidence, rationale_review_status) values
('a1b2c3d4-0001-0001-0001-000000000001', 'novelty', 'unclear', 'openai/gpt-4o', 0.65, 'unreviewed', 'Micro-barb press-fit pins exist in some connector patents; specific geometry and deformation target (plated hole wall) may differentiate — prior art search needed.', 'openai/gpt-4o', 0.65, 'unreviewed'),
('a1b2c3d4-0001-0001-0001-000000000001', 'inventive_step', 'pass', 'openai/gpt-4o', 0.78, 'unreviewed', 'Inverting the deformation target from pin to substrate wall is non-obvious over standard press-fit art.', 'openai/gpt-4o', 0.78, 'unreviewed'),
('a1b2c3d4-0001-0001-0001-000000000001', 'industrial_applicability', 'pass', 'rule-based', 1.0, 'reviewed', 'Connector is a manufactured component with clear industrial use in PCB assemblies.', 'rule-based', 1.0, 'reviewed'),
('a1b2c3d4-0001-0001-0001-000000000001', 'sufficient_disclosure', 'unclear', 'openai/gpt-4o', 0.60, 'unreviewed', 'Barb geometry dimensions and material hardness delta not yet specified — a skilled engineer could not reproduce from current description.', 'openai/gpt-4o', 0.60, 'unreviewed'),
('a1b2c3d4-0001-0001-0001-000000000001', 'clarity_of_claims', 'fail', 'rule-based', 0.90, 'reviewed', 'No claims language drafted yet — this criterion cannot pass until a claim set is written.', 'rule-based', 0.90, 'reviewed'),
('a1b2c3d4-0003-0003-0003-000000000003', 'novelty', 'pass', 'openai/gpt-4o', 0.80, 'reviewed', 'Combination of microencapsulated PCM with perforated silicone bilayer structure not found in reviewed thermal interface literature.', 'openai/gpt-4o', 0.80, 'reviewed'),
('a1b2c3d4-0003-0003-0003-000000000003', 'inventive_step', 'pass', 'openai/gpt-4o', 0.84, 'reviewed', 'Using PCM flow as a self-healing gap-fill mechanism under battery compression is non-obvious.', 'openai/gpt-4o', 0.84, 'reviewed'),
('a1b2c3d4-0003-0003-0003-000000000003', 'industrial_applicability', 'pass', 'rule-based', 1.0, 'reviewed', 'Direct application in EV battery module manufacturing.', 'rule-based', 1.0, 'reviewed'),
('a1b2c3d4-0003-0003-0003-000000000003', 'sufficient_disclosure', 'unclear', 'openai/gpt-4o', 0.70, 'reviewed', 'PCM formulation and encapsulation method need to be specified to enable reproduction.', 'openai/gpt-4o', 0.70, 'reviewed'),
('a1b2c3d4-0003-0003-0003-000000000003', 'clarity_of_claims', 'fail', 'rule-based', 0.90, 'reviewed', 'No claims language drafted — pending patent agent review.', 'rule-based', 0.90, 'reviewed');

insert into prior_art_notes (disclosure_id, url, note, added_by) values
('a1b2c3d4-0001-0001-0001-000000000001', 'https://patents.google.com/patent/US7044753B2', 'Press-fit connector with compliant pin — different deformation mechanism, pin body complies rather than substrate wall.', 'Mei Lin Tan'),
('a1b2c3d4-0003-0003-0003-000000000003', 'https://patents.google.com/patent/US10903521B2', 'Phase-change thermal interface for battery — single-layer, no perforation, different activation mechanism.', 'Suraya Binti Ismail');

insert into activities (disclosure_id, action, actor, detail) values
('a1b2c3d4-0001-0001-0001-000000000001', 'status_changed', 'Reviewer', '{"from": "draft", "to": "under_review"}'),
('a1b2c3d4-0003-0003-0003-000000000003', 'status_changed', 'Reviewer', '{"from": "under_review", "to": "ready_for_agent"}'),
('a1b2c3d4-0003-0003-0003-000000000003', 'reviewer_note_added', 'Reviewer', '{"note": "Strong disclosure — PCM formulation detail still needed before agent handoff."}');