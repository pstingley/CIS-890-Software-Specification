# CIS 771 Criteria 3 and 4 — Evidence and gap analysis (2026-12-18)

**Status:** Updated 18 December 2026 to reflect the required homework in the final Class 7, 8 and 13 decks. The first version of this analysis did not account for it. This document is not an equivalence determination.

**Related scoring:** The [independent CIS 771 evaluation](cis771_breadth_alignment_evaluation_2026_12_18.md) of commit `6919408` scored Criterion 3 at **14/20** and Criterion 4 at **13/20**. This update does not change those scores.

## Evidence reviewed

- [Final syllabus, December 18](../admin/syllabus/CIS_890_Software_Specification_Syllabus_Final_2026_12_18.docx) and [December 16 subject map](../admin/syllabus/CIS_890_Semester_Subject_Map_2026_12_16_2026.xlsx).
- [CIS 771 breadth rubric](cis771_breadth_alignment_template.md).
- Final decks: [Class 7](../slides/class_07/CIS_890_Class_7_APIs_Contracts_Final.pptx), [Class 8](../slides/class_08/CIS_890_Class_8_Alloy_Relational_Analysis_final.pptx) and [Class 13](../slides/class_13/CIS_890_Class_13_Final.pptx).
- [Class 7 expanded notes](../lectures/class_07/CIS_890_Class_7_Instructor_Notes_Expanded.docx), [Class 12 expanded notes](../lectures/class_12/CIS_890_Class_12_Expanded_Instructor_Notes.docx) and [Class 13 expanded notes](../lectures/class_13/CIS_890_Class_13_Expanded_Instructor_Notes.docx).

## Required homework now in the decks

| Deck and slide | What students must do |
| :--- | :--- |
| Class 7, slide 31 | Submit a controlled specification change, a local API contract and a small OpenAPI comparison. |
| Class 7, slide 32 | Identify two interacting components and specify their assumptions, guarantees and interaction. |
| Class 8, slide 29 | Express those contracts in Alloy, check compatibility, introduce an incompatibility, rerun, and explain the counterexample. |
| Class 13, slide 23 (slide 25 in the evaluated deck) | Specify a square-counting algorithm, express it in Lean, prove the loop invariant, termination and correctness, run Lean, and explain the results. |

## Criterion 3 — Architectural contract specification

### Addressed

- **Assume/guarantee contracts are required** (Class 7, slide 32).
- **Machine-checked compatibility between two components is required** (Class 8, slide 29). The first version of this analysis reported this as missing.
- **A seeded incompatibility and its counterexample are required** (Class 8, slide 29).

### Residual limitations

- No required check that the composed components preserve a system-level safety property. Pairwise compatibility alone does not show it.
- One pair of components. No architecture-level treatment of data flow across several components, timing or failure behavior.
- No required non-vacuity witness for the contract model.
- No architecture description language of the SysMLv2/GUMBO kind. This follows from the syllabus, which removes both.
- The semester project requires component interfaces, not formal contracts.
- The Class 7 instructor notes correspond to the earlier deck and do not cover slide 32.

## Criterion 4 — Program verification and proof systems

### Addressed

- **A required loop-invariant proof, termination proof and correctness proof** (Class 13, slide 23). The first version of this analysis described the required Lean work as an occupied-square theorem without invariant or termination.
- **Instructor support for that homework.** The Class 13 notes now cover slide 23. This was added after the evaluated commit.

### Residual limitations

- One small algorithm, with proofs written by AI.
- Little classroom instruction on induction, invariants or decreasing measures. The updated notes give instructor guidance; the slides themselves teach none before the assignment.
- **No correspondence argument** between the Lean definition and the Python or Rust game. The Lean proof verifies the Lean model only.
- The syllabus Week 13 entry also lists a rejected faulty proof and a requirement-to-proof link. Slide 23 asks for neither.
- No proofs about several methods, general data structures or rewriting systems. No Logika-like framework, consistent with the syllabus.
- Class 12 has no homework slide for the Deal contract work listed in the syllabus.

### Correction to existing strengths

The first version listed bounded OCL as an existing strength. No deck or instructor note teaching OCL was found; it appears in the syllabus and subject map only.

## Optional supplemental exercises

The [formal assurance exercises](../assignments/machine_problems/formal_assurance/README.md) remain proposals. They overlap the homework above, and would add:

- **Exercise A:** a composed safety check, non-vacuity witnesses and a supplied reference model.
- **Exercise B:** a supplied reference implementation, a mutation that the proof must reject, and a bounded Python correspondence check.

Neither should be made mandatory only to raise a rubric score. Adopt one if it serves the specification objectives of the course. The Python checks cannot establish the correctness of a Python or Rust implementation; they are finite correspondence evidence.

## Acceptance status

| Gate | Status |
| :--- | :--- |
| Identify concrete remaining gaps against the rubric | Updated above |
| Draft minimal supplemental artifacts in the existing toolchain | Done |
| Execute Python finite reference checks | 3 tests passed |
| Execute Alloy positive and negative commands in the Software Factory | Pending |
| Execute Lean original, mutated and restored source in the Software Factory | Pending |
| Instructor decides whether to adopt either exercise, and how it is graded | Pending |
| Advisor accepts the targeted alternatives as equivalent | Pending |
| Claude Sonnet dual-rubric evaluation | Done for commit `6919408`; supplemental exercises excluded |

Planned activities are not completed evidence, and a numerical alignment score is not a measure of curriculum quality.
