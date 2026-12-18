# CIS 771 Breadth Alignment Evaluation of CIS 890

| Field | Value |
| :--- | :--- |
| Model | Claude Sonnet 5.5 (`claude-sonnet-5-5`) |
| Evaluation date | 2026-12-18 |
| Git commit evaluated | `69194084a84809304fcbe176fbbebd6b7e504427` (branch `main`) |
| Rubric | [cis771_breadth_alignment_template.md](cis771_breadth_alignment_template.md), criteria and weights unmodified |
| **Score** | **73 / 100** |
| December 9 baseline | 74 / 100 (difference: −1) |

## Summary

The course requires students to do real formal work: a reviewed state model (Week 6), Alloy checking of component contracts with a deliberately injected incompatibility (Week 8), and a Lean loop-invariant and termination proof (Week 13). The strongest criterion is automated constraint analysis. The weakest is program verification, where one small AI-assisted proof assignment has no supporting instruction on induction, invariants or termination.

| # | Criterion | Score | Level |
| :-- | :--- | :-- | :--- |
| 1 | Formal Semantic Modeling and Abstraction | **15 / 20** | Between levels 3 and 5 |
| 2 | Automated Constraint Analysis | **17 / 20** | Level 5 |
| 3 | Architectural Contract Specification | **14 / 20** | Between levels 3 and 5 |
| 4 | Program Verification and Proof Systems | **13 / 20** | Just above level 3 |
| 5 | End-to-End Translation and Reliability | **14 / 20** | Between levels 3 and 5 |
| | **Total** | **73 / 100** | |

The rubric does not label scores 13–15. Scores in that band are interpolations between the level 3 and level 5 descriptions. A different careful reader could reasonably differ by about two points per criterion, so the one-point difference from the baseline is not evidence of a decline.

## Correction (18 December 2026)

An earlier version of this report treated the Riemann Hypothesis statements on Class 13 slides 2–3 as an error. That was wrong. Levent Alpöge announced a proof on 20 November 2026; the [Lean FRO and Mathlib Initiative certified it](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) on 21 November; and the [Clay Mathematics Institute](https://www.claymath.org/news/millennium-prize-problems-update/) on 4 December called the announcement of a formally verified proof "a moment of enormous historic significance". Clay distinguishes this from rigorous human understanding, which it expects to be an arduous journey, and its statement announces no prize award. The related deficiency has been removed. **No score changes:** none of the scores rested on it.

## Changes since the evaluated commit

The Class 13 instructor notes, the Class 13 and 14 Markdown companions and the gap analysis were updated after this evaluation. Those edits are not part of the evaluated commit and have not been rescored. Findings below describe commit `6919408`.

## How evidence was weighed

- **Required work counts most.** Homework slides and required submissions carry the most weight. Instructor demonstrations show that material is taught, not that students can do it.
- **The syllabus is a plan.** An activity listed only in the syllabus or subject map, with no deck, notes or assignment delivering it, receives little credit.
- **A checked model is not a checked program.** An Alloy, TLC or Lean result is evidence about that model. It says nothing about separately written Python or Rust without a correspondence argument.
- **Proposals are not requirements.** The [supplemental formal assurance exercises](../assignments/machine_problems/formal_assurance/README.md), suggested rubrics in expanded notes, and extension slides are not counted.

**Coverage.** Syllabus, subject map, extracted text of the slide decks including speaker notes, selected slide images, instructor notes, Markdown companions and assignments. Instructor notes and early machine problems were sampled and searched rather than all read line by line. The instructor's original decks, held outside the repository, were compared: the final decks for Classes 7, 8, 13 and 15 are byte-identical, and Class 14 has identical text and notes. No course Alloy, TLA+ or Lean model was executed for this evaluation.

## Artifact key

| Key | Artifact |
| :-- | :--- |
| Syl | [Syllabus, 18 December](../admin/syllabus/CIS_890_Software_Specification_Syllabus_Final_2026_12_18.docx) |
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

## Criterion 1 — Formal Semantic Modeling and Abstraction: 15 / 20

**Justification.** The course goes well beyond natural language and diagrams: it uses sets, relations, state tuples, invariants, guarded transitions and relational logic, and it requires students to submit a mathematical model. It stops short of level 5 because depth of reasoning in the modeling languages is limited and modeling usually follows existing code.

**Required of students**
- C6 slides 26–27: submit a reviewed state model and diagram, with missing-transition and invalid-transition cases and an explanation of each seeded defect.
- C8 slides 27 and 29: reproducible Alloy model; express Week 7 component contracts in Alloy.
- C13 slide 25: express a counting algorithm in Lean.

**Demonstrated or taught**
- C6 slides 8, 12, 19 and 21: approval invariant, transition relation, seeded defect, reference traces.
- C8 slide 12: ten-state Tic-Tac-Toe Alloy model with ordering, facts, assertions and runs.
- C10: TLA+/TLC on Tic-Tac-Toe.

**Remaining deficiencies**
- Students are directed to have AI write the models (C8 slide 6, slide 29). Little is required to show they can write or read relational or temporal operators unaided.
- "Before writing source code" is mostly not met. C10 slide 15 tells the agent to model what the code does where code and specification disagree.
- C10 slide 8 misreads the TLA+ notation: membership is read as "is not in" and conjunction as "Union". The expanded notes give the correct reading; the slide does not.
- The C10 homework (slide 29) asks students to install the tools and run through the exercises. It does not require a student-authored temporal model, although the syllabus Week 10 calls for a TLC model, an invariant violation and a progress failure.
- The syllabus lists Z notation for Week 6 and bounded OCL for Weeks 6–7. The C6 deck has no Z, and no deck or notes teach OCL. Z appears only as an AI-written demonstration (C12 slides 7–11).

## Criterion 2 — Automated Constraint Analysis: 17 / 20

**Justification.** This meets level 5. Students are required to run an analyzer, obtain a counterexample, explain it and assess a change against it. C8 slide 29 asks for exactly this: check assumption/guarantee compatibility, introduce an incompatibility, rerun, and explain the counterexample.

**Required of students**
- C8 slide 29: Alloy model, verification results and explanation of the incompatibility.
- C8 slide 27: instance, deliberately failing check, correction, stated scope and requirement trace.
- [C9 slide 12](../slides/class_09/CIS_890_Class_9_Revised_Software_Factory_Toolkit_11_3_2026.pptx) and [expanded notes](../lectures/class_09/CIS_890_Class_9_Revised_Expanded_Instructor_Notes_11_3_2026.docx): counterexample before correction, then rerun.
- C11 slide 19: TLC comparison for a reviewed change.

**Demonstrated or taught**
- C8 slides 8–10 and 18–24: access and approval models, seeded defect, self-approval extension, finite-scope limits.
- C9 slides 21–24 and 29: non-vacuity witnesses and result interpretation, including timeout treated as failure.
- C10 slides 16–21: configuration error, deadlock, repair, clean TLC run.
- C12 slide 11: the instructor reports that CZT returned a success code on a corrupted input, a useful lesson in checking the checker.

**Remaining deficiencies**
- Several teaching models assert what a fact already states (C8 slide 8; slides 18–23), so the clean check cannot fail. The notes acknowledge the repetition; the slides do not warn students against it.
- The deliverables do not require a non-vacuity witness for the contract exercise.
- Explanation of counterexamples is delegated to the AI (C8 slide 29), with no required independent account.
- The speaker notes on the C8 final deck belong to the Week 2 agent lesson and do not match the slides. This is also true of the instructor's original file.
- The C8 instructor notes predate the final deck and do not cover the component-contract homework.

## Criterion 3 — Architectural Contract Specification: 14 / 20

**Justification.** Well above level 3, which describes courses that omit behavioral pre/post contracts at the architectural level. Here assumptions, guarantees, preconditions, postconditions and composition compatibility are taught and then machine-checked in required homework. It is below level 5 because there is no architecture description language or architectural model of the kind SysMLv2 and GUMBO provide, and the exercise covers one pair of components.

**Required of students**
- C7 slide 31: controlled specification change, local API contract and a small OpenAPI comparison.
- C7 slide 32: identify two interacting components and specify assumptions and guarantees.
- C8 slide 29: express those contracts in Alloy and check compatibility.
- C14 slide 47: system boundaries and component interfaces for the semester project.

**Demonstrated or taught**
- C7 slides 9–14: contract vocabulary, accepted and rejected approval contracts, composition, and a witness (135 items) showing an incompatible guarantee and assumption.
- C7 slides 22, 24–25: idempotency; OpenAPI and JSON Schema; schema-valid but behavior-invalid requests.
- C13 slide 22: component specifications with timeouts and failover, in natural language.

**Remaining deficiencies**
- No required system-level safety property is shown to follow from composed contracts. Pairwise compatibility alone does not establish it.
- No formal treatment of data flow across several components, timing or failure behavior at architecture level.
- The capstone does not require formal contracts.
- The expanded C7 notes correspond to the earlier 32-slide deck and do not cover the contract homework on slide 32.

## Criterion 4 — Program Verification and Proof Systems: 13 / 20

**Justification.** C13 slide 25 requires a Lean proof of a loop invariant, termination and correctness. The level 3 description ("no required formal proofs of termination or loop invariants") therefore no longer applies. The score stays at the bottom of the next band because this is a single small algorithm, the proof is AI-assisted, and nothing earlier teaches the proof techniques.

**Required of students**
- C13 slide 25: working Lean installation, algorithm specification, Lean model, verified proofs and explanation. The invariant is "running count equals occupied squares examined".
- C12 has no homework slide. Its contract work appears in the syllabus only.

**Demonstrated or taught**
- C13 slides 4–8: Lean theorems (occupied-square rejection, geometry and ontology examples).
- C12 slides 12–13: a Deal postcondition catching a seeded defect at run time.
- C11 slides 13–15: a bounded Rust port and a mutation that removes a guard.

**Lean model versus implementation.** The required theorem verifies the Lean definition of the algorithm. It does not verify the Python or Rust Tic-Tac-Toe programs. C13 slide 2 makes this distinction correctly. The assignment does not ask students for a correspondence argument between the two.

**Remaining deficiencies**
- No deck or note teaches induction, loop invariants or decreasing measures before the assignment. The only guidance found is in the [Class 13 Markdown companion](../lectures/class_13/lecture_13.md).
- No requirement that the proof contain no `sorry` or added axioms, and no rejected faulty proof, although the syllabus Week 13 requires the latter.
- No proofs about general sequences, several methods or rewriting systems.
- Both sets of C13 instructor notes predate the homework slide.

## Criterion 5 — End-to-End Translation and Reliability: 14 / 20

**Justification.** The course is above level 3 because it requires traceability and verification linkage, not only manual model-guided coding. It is short of level 5 because models and contracts do not drive code generation; they are related to code through hand-built tables, tests and review.

**Required of students**
- C11 slide 19: reviewed OpenSpec change, TLC comparison, correspondence table, Rust operation and contract, tagged scenarios with raw results, and a detected and corrected defect.
- C9 slides 42–43: a requirement change carried through fresh factory reports and a reviewed pull request, graded out of 100.
- C14 slide 47: a specification from which an agent can build a working application.

**Demonstrated**
- C9 slides 20 and 28–30: correspondence table, eight verification gates, evidence manifest with hashes.
- C11 slides 13–17: the same Gherkin scenario run against Rust, mutation, evidence identity.
- C15: BMAD roles, control gates (slide 23) and verification-tool selection (slide 20 and the slide 25 image).

**Remaining deficiencies**
- The reference factory package (`Class9_Software_Factory.zip`) is not in the repository, so its recorded results could not be checked, and the required submission depends on it.
- The Alloy-to-Python link is a correspondence table and tests. No Lean result is connected to any implementation.
- C14 slide 47 lists specification, description and verification deliverables, but no built or tested system. The syllabus grades the project (40%) on specifying, building, testing and demonstrating it, and elsewhere says project scope and grading are still to be confirmed.
- C11 slide 2 names `cucumber-rs` as the baseline while slides 13–14 use Python `pytest-bdd` to call Rust.

---

## Comparison with the December 9 baseline

The baseline is 74/100. The repository holds no December 9 CIS 771 report, so no criterion-by-criterion comparison is possible. This score was set before the other December 9 report and the gap analysis were read.

## The 18 December gap analysis is out of date

[criteria_3_4_gap_analysis_2026_12_18.md](criteria_3_4_gap_analysis_2026_12_18.md), which the course README links, reports two gaps that the final decks largely close:

| Gap analysis says | Found in the final decks |
| :--- | :--- |
| No required machine-checked demonstration of guarantee-to-assumption compatibility | C8 slide 29 requires it. A composed safety property is still missing. |
| The required Lean work is an occupied-square proof without invariant or termination | C13 slide 25 requires invariant, termination and correctness proofs. A correspondence argument is still missing. |

It also lists bounded OCL as an existing strength; no teaching material for OCL was found. The proposed Exercises A and B still add useful things (a composed safety check, a faulty-proof mutation and a Python correspondence check), but they overlap existing homework more than the analysis indicates.

## Difference in course objectives

CIS 890 is a Software Specification course. Its syllabus removes Slang/Logika and SysMLv2/GUMBO and emphasizes choosing evidence in proportion to risk. Some distance from the level 5 descriptions, especially a Logika-like proof framework in Criterion 4, follows from that choice. The scores above apply the rubric as written and are not adjusted for it.

## Options for narrowing the gaps

These are not recommended new requirements. Adopt one only where it serves the course's specification objectives, not to raise a score.

- Teach invariants, induction and termination before C13 slide 25 (Criterion 4).
- Show a composed safety property and a non-vacuity witness alongside the C8 homework (Criteria 2 and 3).
- Ask for a short explanation of a model or counterexample in the student's own words (Criteria 1 and 2).
- Correct C10 slide 8 and the C8 speaker notes.
- Make C14 slide 47 agree with the syllabus, which requires a built and demonstrated project (Criterion 5).
