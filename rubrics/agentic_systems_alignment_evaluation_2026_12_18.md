# Agentic Systems Alignment Evaluation of CIS 890

| Field | Value |
| :--- | :--- |
| Model | Claude Sonnet 5.5 (`claude-sonnet-5-5`) |
| Evaluation date | 2026-12-18 |
| Git commit evaluated | `69194084a84809304fcbe176fbbebd6b7e504427` (branch `main`) |
| Rubric | [agentic_systems_alignment_template.md](agentic_systems_alignment_template.md), criteria and weights unmodified |
| **Score** | **70 / 100** |
| December 9 baseline | 71 / 100 (difference: −1) |

## Summary

The course's clearest strength is the rule that an agent's proposal is not evidence: analyzers, tests and proof checkers must confirm it. The clearest gaps are containment (no material shows a merge or deployment being blocked when a specification is violated) and systematic treatment of agent failure modes.

| # | Criterion | Score | Level | December 9 | Change |
| :-- | :--- | :-- | :--- | :-- | :-- |
| 1 | A Priori Specification Gate | **21 / 30** | Between levels 3 and 5 | 22 | −1 |
| 2 | Distributed Architectural Contracts | **16 / 25** | Between levels 3 and 5 | 14 | +2 |
| 3 | Epistemic Verification Boundaries | **17 / 20** | Level 5 | 18 | −1 |
| 4 | GitOps and CI/CD Containment | **9 / 15** | Between the defined bands | 11 | −2 |
| 5 | Failure Mode and Drift Analysis | **7 / 10** | Just below level 5 | 6 | +1 |
| | **Total** | **70 / 100** | | **71** | **−1** |

The rubric leaves ranges between its levels undefined; scores there are interpolations. A different careful reader could reasonably differ by about two points per criterion, so the total should be read as essentially unchanged from the baseline. These scores were set before the December 9 report was read.

## Correction (18 December 2026)

An earlier version of this report treated the Riemann Hypothesis statements on Class 13 slides 2–3 as an error. That was wrong. Levent Alpöge announced a proof on 20 November 2026; the [Lean FRO and Mathlib Initiative certified it](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) on 21 November; and the [Clay Mathematics Institute](https://www.claymath.org/news/millennium-prize-problems-update/) on 4 December called the announcement of a formally verified proof "a moment of enormous historic significance". Clay distinguishes this from rigorous human understanding, which it expects to be an arduous journey, and its statement announces no prize award. The related deficiency has been removed. **No score changes:** none of the scores rested on it.

## Changes since the evaluated commit

The Class 13 instructor notes, the Class 13 and 14 Markdown companions and the gap analysis were updated after this evaluation. Those edits are not part of the evaluated commit and have not been rescored. Findings below describe commit `6919408`.

## How evidence was weighed

- **Required work counts most.** Instructor demonstrations show that material is taught, not that students can do it.
- **The syllabus is a plan.** An activity listed only there, with no deck, notes or assignment delivering it, receives little credit.
- **A checked model is not a checked program.** An Alloy, TLC or Lean result is evidence about that model, not about separately written Python or Rust.
- **Proposals are not requirements.** Supplemental exercises, suggested rubrics and extension material are not counted.

**Coverage.** Syllabus, subject map, extracted text of the slide decks including speaker notes, selected slide images, instructor notes, Markdown companions and assignments. Instructor notes and early machine problems were sampled and searched rather than all read line by line. The instructor's original decks, held outside the repository, were compared: the final decks for Classes 7, 8, 13 and 15 are byte-identical, and Class 14 has identical text and notes. No course Alloy, TLA+ or Lean model was executed.

## Artifact key

| Key | Artifact |
| :-- | :--- |
| Syl | [Syllabus, 18 December](../admin/syllabus/CIS_890_Software_Specification_Syllabus_Final_2026_12_18.docx) |
| C1 | [Class 1 deck](../slides/class_01/Week_1_Software_Specification_Final.pptx) |
| C2 | [Class 2 deck](../slides/class_02/Week_2_Specifications_and_Agents.pptx) |
| C3 | [Class 3 deck](../slides/class_03/Week_3_Agent_Setup_and_Specification_Toolkit_10_12_2026.pptx) |
| C4 | [Class 4 deck](../slides/class_04/Week_4_ReAct_Priorities_and_Toolkit_v2_10_12_2026.pptx) |
| C6 | [Class 6 deck](../slides/class_06/Week_6_Mathematical_Models_and_Toolkit_10_12_2026.pptx) |
| C7 | [Class 7 final deck](../slides/class_07/CIS_890_Class_7_APIs_Contracts_Final.pptx) |
| C8 | [Class 8 final deck](../slides/class_08/CIS_890_Class_8_Alloy_Relational_Analysis_final.pptx) |
| C9 | [Class 9 deck](../slides/class_09/CIS_890_Class_9_Revised_Software_Factory_Toolkit_11_3_2026.pptx) |
| C10 | [Class 10 deck](../slides/class_10/CIS_890_Class_10_Temporal_Specifications_11_13_2026.pptx) |
| C11 | [Class 11 deck](../slides/class_11/CIS_890_Class_11_Model_Code_Acceptance_Rust_11_18_2026.pptx) |
| C12 | [Class 12 deck](../slides/class_12/CIS_890_Class_12.pptx) |
| C13 | [Class 13 final deck](../slides/class_13/CIS_890_Class_13_Final.pptx) |
| C14 | [Class 14 final deck](../slides/class_14/CIS_890_Class%20-%2014_final.pptx) |
| C15 | [Class 15 final deck](../slides/class_15/CIS_890_Class%20-%2015%20Final.pptx) |

---

## Criterion 1 — A Priori Specification Gate: 21 / 30

**Justification.** The course clearly exceeds informal acceptance criteria: it teaches invariants, state machines and reviewed specifications, and requires several of them. It does not strictly enforce them. Nothing stops an agent from generating code without an approved specification, and no agent's control logic is proved against one.

**Required of students**
- C3 slide 60: submit a reviewed specification and syntax contract, then build with OpenSpec.
- C6 slides 26–27: reviewed state model with invalid-transition cases.
- C11 slide 19: reviewed OpenSpec change before the Rust work.
- C14 slide 47: workflow, termination conditions, resource limits and acceptance criteria for the research agent.

**Demonstrated or taught**
- C1 slide 17 (deliberate unspecified baseline) and slide 23 (variation versus nonconformance).
- C2 slide 11 and slides 43–45: review recovered claims, rebuild from a frozen specification and compare.
- C3 slide 9: model proposal, permission, execution and verified success are separate.
- C6 slides 8 and 12: invariant and transition relation.

**Remaining deficiencies**
- No enforced specification-first gate.
- C10 slide 15 derives the temporal model from the code. The CodeFlow specifications ([spec.md](../assignments/machine_problems/class_14/spec.md), CodeFlow_Universal.docx) were written around an implementation already under way.
- OCL, named in this criterion and in the syllabus, is not taught in any deck or notes.
- The capstone does not require a formal state machine or invariant.

## Criterion 2 — Distributed Architectural Contracts: 16 / 25

**Justification.** Component contracts and API schemas are taught and partly required, which is more than standalone scripts or unformalized monoliths. The level 5 requirement, that agents or services communicate only through validated payload schemas, is not met.

**Required of students**
- C7 slide 31: local API contract and a small OpenAPI HTTP comparison.
- C7 slide 32 and C8 slide 29: assumptions and guarantees for two components, checked in Alloy.
- C3 slide 60: a supported-syntax contract for the flowcharter.
- C14 slide 47: system boundaries and component interfaces.

**Demonstrated or taught**
- C3 slides 16 and 25–26: tool contract, structured outputs, evidence schema for a research assistant.
- C7 slides 9–14 and 22–25: assume/guarantee composition, idempotency, OpenAPI, JSON Schema.
- C13 slide 22: component specifications in natural language.
- C15: roles hand persistent artifacts to one another, without schema validation.

**Remaining deficiencies**
- No assignment requires runtime validation of messages between agents or services, or rejection of malformed payloads.
- No multi-service or multi-agent system is required.
- The capstone slide does not mention data schemas. At the evaluated commit that guidance appears only in the [Class 14 Markdown companion](../lectures/class_14/lecture_14_specifying_agentic_ai.md); the final deck has no note on slide 47.

## Criterion 3 — Epistemic Verification Boundaries: 17 / 20

**Justification.** This meets level 5. Deterministic checkers are integrated into required work and the principle is stated explicitly.

**Required of students**
- C8 slides 27 and 29: Alloy Analyzer results for AI-written models.
- C11 slide 19: raw acceptance results and a detected defect.
- C9 slides 42–43: fresh factory reports and individual defense.
- C13 slide 25: proofs that Lean itself must accept.

**Demonstrated or taught**
- C3 slide 9, and the syllabus rule that agents may not silently weaken requirements to obtain a clean run.
- C7 slide 25: a schema-valid request can still violate behavior.
- C9 slides 28–30: deterministic gates, result interpretation, hashed evidence.
- C12 slides 11–13: checking the checker (CZT false success) and Deal catching a violation.

**Model versus implementation.** The required Lean result concerns the Lean definition only. C13 slide 2 says so. C8 and C10 results are bounded model evidence.

**Remaining deficiencies**
- The same AI often writes the model, the property and the explanation. Independence of the property from the model is not taught, and some examples assert what a fact already states (C8 slide 8; slides 18–23).
- Specification review in C15 relies on one model reviewing another, and BMAD reviewers are model personas. The human remains responsible, but this is not deterministic verification.
- C14 slide 18 answers "Should generated skills be reviewed?" with "No", qualified by a note that production needs security review.

## Criterion 4 — GitOps and CI/CD Containment: 9 / 15

**Justification.** Repository-based specifications, GitHub Actions, pull-request review and configuration management are present. The defining element of level 5, that a specification violation physically blocks deployment, is not. No level is defined between 3 and 12; 9 reflects traceable, partly automated workflow without enforced blocking.

**Required of students**
- C9 slides 42–43: reviewed pull request with fresh verification reports.
- C9 slide 12: commit the reproducible Alloy setup and evidence.
- Syl Week 13: a GitHub Actions run with a deliberately failing check. No deck or assignment delivers this.

**Demonstrated or taught**
- C9 slide 18: workflow file and publication through GitHub; the notes publish documentation only after verification succeeds.
- C15 slides 20–23 and 37: CI drafting, configuration management, release sign-offs, decisions recorded as GitHub issues.

**Remaining deficiencies**
- No material requires or configures branch protection or required status checks.
- C15 control gates are instructions to agent personas, not repository controls.
- The [lab setup document](../assignments/machine_problems/class_09/Lab%20setup%2011_4_2026.docx) records GitHub Actions as not yet configured.
- The repository has no workflow that checks course specifications or models. Its one workflow copies a template to other repositories.

## Criterion 5 — Failure Mode and Drift Analysis: 7 / 10

**Justification.** All four named failure areas appear, and the Class 14 case study is an unusually candid record of drift, hard-coding and false success. The course does not systematically map each to a required defense.

**Required of students**
- C14 slide 47: termination conditions, resource limits, security requirements and source citation.
- C3 slide 60 and C6 slides 26–27: explain rejected proposals and seeded defects.

**Demonstrated or taught**
- C14 slides 22–41 (instructor case study): repeated failures, a lost requirement (slide 33), and reported success that was not real.
- C2 slide 30: trust boundary; notes cover prompt injection and least privilege.
- C3 slides 30–31: limits, progress detection and a budget requirement with an acceptance test; context window as a finite budget (slide 12).
- C4: execution limits.
- C15: threat modeling with STRIDE and abuse cases.

**Remaining deficiencies**
- No required exercise defends against prompt injection or context exhaustion.
- The C14 case study ends without a mapping from each failure to a preventing control. The expanded notes propose one, as suggestions only.
- The final CodeFlow output shown on C14 slide 41 is wrong although it is labelled `COMPLETE`: in `print_inventory`, the loop body is an empty placeholder and its statement is drawn after the loop exit. The slide presents this run as working. It would make a strong further teaching example.

---

## Why the scores differ from December 9

The final decks for Classes 7, 8, 13, 14 and 15 are dated 18 December, after the baseline, and the syllabus was revised.

- **Criterion 1 (−1):** weight given to the missing OCL material and to models derived from existing code.
- **Criterion 2 (+2):** the component-contract homework (C7 slide 32, C8 slide 29) is new evidence.
- **Criterion 3 (−1):** weight given to the independence of properties from models.
- **Criterion 4 (−2):** the baseline credited CI runs with failing checks in Weeks 13–14. I found that requirement in the syllabus but no deck or assignment delivering it.
- **Criterion 5 (+1):** the capstone now requires termination, resource and security specification.

## Difference in course objectives

CIS 890 teaches software specification, not agent platform engineering or software development. Building distributed agent services (Criterion 2) and enforcing deployment pipelines (Criterion 4) are partly outside that purpose. The scores apply the rubric as written and are not adjusted for it.

## Options for narrowing the gaps

These are not recommended new requirements. The course teaches specification, and none of them should be made mandatory only to raise a score.

- Demonstrate once, as instructor material, a failing check that blocks a merge (Criterion 4).
- Show a schema-validated message and a rejected malformed payload in a specification example (Criterion 2).
- Turn the C14 case study into a short table of failure, control and test, including prompt injection (Criterion 5).
- Encourage review of limits and invariants before the capstone build (Criterion 1).
- Discuss how to justify a checked property independently of the model that satisfies it (Criterion 3).
