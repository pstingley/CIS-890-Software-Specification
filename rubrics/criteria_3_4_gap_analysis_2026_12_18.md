# CIS 771 Criteria 3 and 4 — Evidence and gap analysis (2026-12-18)

Status: preliminary audit and proposed targeted remediation; not a Claude Sonnet evaluation or an equivalence determination.

## Current evidence reviewed

- [Final syllabus, December 18](../admin/syllabus/CIS_890_Software_Specification_Syllabus_Final_2026_12_18.docx) and [December 16 subject map](../admin/syllabus/CIS_890_Semester_Subject_Map_2026_12_16_2026.xlsx).
- [CIS 771 breadth rubric](cis771_breadth_alignment_template.md).
- [Class 7 expanded teaching notes](../lectures/class_07/CIS_890_Class_7_Instructor_Notes_Expanded.docx), [Class 12 expanded notes](../lectures/class_12/CIS_890_Class_12_Expanded_Instructor_Notes.docx), and [Class 13 expanded notes](../lectures/class_13/CIS_890_Class_13_Expanded_Instructor_Notes.docx).

## Criterion 3 — Architectural contract specification

Existing strengths: policy-to-software allocation, precise local and distributed API contracts, explicit error and state effects, bounded OCL, Deal preconditions/postconditions, and Week 8 Alloy relational analysis. Class 7 explicitly distinguishes schema validity from correct runtime behavior and discusses compatibility.

Specific gap: there is no required machine-checked demonstration that one component's formal guarantee implies the next component's assumption and that composition preserves an architectural safety obligation. Merely adding API/schema validation or naming SysMLv2/GUMBO would not establish this.

Proposed targeted addition: [Exercise A](../assignments/machine_problems/formal_assurance/README.md), using the familiar Alloy Analyzer to check component compatibility, composed safety and a seeded incompatible gateway contract. This is a candidate alternative to the removed SysMLv2/GUMBO exercise, subject to instructor acceptance and actual tool run.

## Criterion 4 — Program verification and proof systems

Existing strengths: Python Deal contracts, lint and runtime tests, model-to-code correspondence, a bounded Rust port, optional Kani harness, and a required small machine-checked Lean theorem. Class 13 instructor notes explicitly distinguish the occupied-square Lean theorem from a separately implemented Rust game; this is correct epistemic calibration.

Specific gap: the required Lean occupied-square proof is not a source-level traversal proof with an explicit invariant, termination argument and refinement/correspondence. Optional Kani cannot count as a common mandatory exercise. The current syllabus already explains that model checking and proof have different scope and cost from routine testing.

Proposed targeted addition: [Exercise B](../assignments/machine_problems/formal_assurance/README.md), executable Lean code plus a checked invariant, decreasing list-length argument and refinement theorem, and an explicit, bounded Python correspondence check. Requires materialized Lean output and an independently defended mutation result. No claim of formal verification of Python/Rust is made; if formal proof of that language's actual implementation is required, the exercise remains only partial.

## Acceptance of proposed changes

| Gate | Status |
| --- | --- |
| Identify concrete remaining gaps against rubric | Done |
| Draft minimal supplemental artifacts in existing toolchain | Done |
| Execute Python finite reference checks | 3 tests passed |
| Execute Alloy positive/negative commands in Software Factory | Pending |
| Execute Lean original/mutated/restored source in Software Factory | Pending |
| Instructor specifies whether exercises are mandatory and how graded | Pending |
| Advisor accepts equivalence of targeted alternatives | Pending |
| Claude Sonnet dual-rubric rerun on final, accepted evidence | Pending |

Do not score planned activities as completed proof or equate a numerical alignment score with curriculum quality. The syllabus remains specification-centered and the accepted public course package is unchanged except for these clearly identified proposed supplemental artifacts. Use the existing course's risk/cost-selected evidence strategy rather than requiring every available formalism on every requirement.
