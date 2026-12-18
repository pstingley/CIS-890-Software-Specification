---
yaml_schema_version: "2.10"
document_version: "1.0"
document_last_updated_date: "2026-10-07"
document_monotonicity: "REQUIRED - Ensure document_version and timestamps strictly increment on every update of the target document. Reject regressions."
anti_cwa_cardinal_rule: "ALWAYS ASK, NEVER INFER. Do not hallucinate physical world state, task completion, or implicit preferences."
routing_clearance: "AUTHORIZED EXCLUSIVELY FOR TIER 0 [ARCHITECT] AND TIER 1 [ORCHESTRATOR] NODES."
---

# 🧭 BREADTH RUBRIC: Software Specification (CIS 771 Alignment)

**Document Purpose:** 
An evaluation matrix to score arbitrary syllabi, transfer credits, or proposed PhD program-of-study courses against the canonical Kansas State University CIS 771 (Software Specifications) standard for the Software Engineering breadth requirement.

To satisfy the CIS 771 standard, a course must provide "deep semantic reasoning about development artifacts such as functional models, architecture, and source-code implementations."

## 📊 Evaluation Criteria & Scoring Weights (100-Point Scale)

| Criterion | Weight | Focus Area (Derived from CIS 771) |
| :--- | :--- | :--- |
| **[1] Formal Semantic Modeling & Abstraction** | 20 pts | Mathematical/set-theoretic modeling of software execution behavior (e.g., Alloy, Sets/Relations). |
| **[2] Automated Constraint Analysis** | 20 pts | Executable specifications; querying constructed models to mathematically assess refinement impacts. |
| **[3] Architectural Contract Specification** | 20 pts | Formal modeling languages governing system architecture and behavioral contracts (e.g., SysMLv2, GUMBO). |
| **[4] Program Verification & Proof Systems** | 20 pts | Rigorous source-code verification using formal logic, rewriting systems, and termination proofs (e.g., Logika). |
| **[5] End-to-End Translation & Reliability** | 20 pts | Bridging high-level semantic models to code generation and debugging (e.g., HAMR framework). |

---

### 1. Formal Semantic Modeling & Abstraction (20 Points)
*Does the syllabus require students to model software systems using formal, mathematical abstraction (e.g., set theory, relational logic) before writing source code?*

* **1 – Fatal Misalignment (0–4 pts):** Specification is treated purely as natural-language requirements engineering (e.g., user stories, informal use cases).
* **3 – Partial Differentiation (8–12 pts):** Teaches diagrammatic abstraction (e.g., standard UML) or lightweight modeling, but lacks a strict foundation in basic set theory and relational logic.
* **5 – Sovereign Consonance (16–20 pts):** Requires deep semantic reasoning using mathematical abstractions (analogous to the Alloy framework or Daniel Jackson's *Software Abstractions*). Students must define states, invariants, and transitions formally.

### 2. Automated Constraint Analysis (20 Points)
*Does the syllabus teach executable specifications that can be automatically analyzed to catch design flaws early?*

* **1 – Fatal Misalignment (0–4 pts):** Relies exclusively on human peer-review or manual inspection to validate system designs.
* **3 – Partial Differentiation (8–12 pts):** Employs simulation or test-driven development (TDD), but testing is empirical/stochastic rather than mathematically exhaustive.
* **5 – Sovereign Consonance (16–20 pts):** Mandates the use of constraint analyzers (e.g., Alloy Analyzer) to automatically query models, generate counterexamples, and rigorously assess the impact of model refinements against defined constraints.

### 3. Architectural Contract Specification (20 Points)
*Does the syllabus cover formal architectural modeling languages and the specification of component contracts?*

* **1 – Fatal Misalignment (0–4 pts):** System architecture is drawn informally (e.g., whiteboarding boxes and arrows) without enforceable semantics.
* **3 – Partial Differentiation (8–12 pts):** Teaches structural design patterns and interface definitions, but omits formal pre/post-condition behavioral contracts at the architectural level.
* **5 – Sovereign Consonance (16–20 pts):** Enforces rigorous system architecture design using modern, formal modeling languages (analogous to SysMLv2) and explicit contract specifications (analogous to GUMBO contracts) governing how components interact.

### 4. Program Verification & Proof Systems (20 Points)
*Does the syllabus teach the mathematical verification of source-code implementations?*

* **1 – Fatal Misalignment (0–4 pts):** Software correctness is taught entirely through black-box and white-box testing. No formal proofs are required.
* **3 – Partial Differentiation (8–12 pts):** Introduces assertions and design-by-contract (e.g., JML), but does not require students to construct formal proofs of termination or loop invariants.
* **5 – Sovereign Consonance (16–20 pts):** Employs a formal pedagogical or research program verification framework (analogous to Logika). Students must construct proofs for methods, loops, sequences, termination, and rewriting systems.

### 5. End-to-End Translation & Reliability (20 Points)
*Does the syllabus unify high-level modeling, architectural specification, and low-level source code into a cohesive pipeline for highly reliable software?*

* **1 – Fatal Misalignment (0–4 pts):** Specification and coding are treated as fundamentally disconnected phases.
* **3 – Partial Differentiation (8–12 pts):** Models are used to manually guide coding, but there is no automated generation, traceability, or verification linkage between the model and the executable.
* **5 – Sovereign Consonance (16–20 pts):** Demonstrates an integrated toolchain where high-level semantic models and architectural contracts directly drive verified code generation, testing, and debugging (analogous to the capabilities provided by the HAMR framework).
