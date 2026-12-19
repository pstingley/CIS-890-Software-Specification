# CIS 890 — Class 13: Finishing Formal Methods and Visual Specifications

**Instructor:** Patrick Stingley  
**Sources:** [Final presentation (23 slides)](../../slides/class_13/CIS_890_Class_13_Final.pptx), [instructor notes](CIS_890_Class_13_Instructor_Notes.docx), and [expanded instructor notes](CIS_890_Class_13_Expanded_Instructor_Notes.docx).

## Purpose

Connect a specification artifact to the question it answers, the check that provides evidence, and the limits of that evidence. The class introduces Lean proof and visual and workflow specification.

## Slides 1–8 — Lean and formal reasoning

Slide 1 sets the agenda: Lean 4, the Riemann Hypothesis, the Navier–Stokes equations and visual specification (Figma, BPMN, Flowable). No later slide covers Navier–Stokes, BPMN or Flowable.

- Slide 2 states that Lean was used to prove the Riemann Hypothesis and that "nobody can read it."
- Slide 3 lists recent results: on 20 November 2026 Levent Alpöge used Claude and Lean to provide a proof of the Riemann Hypothesis; on 12 December OpenAI published 12 AI-generated mathematical manuscripts; on 16 December Kaiyi Zhang published a paper on elliptic curves and Bitcoin cryptography.

**Companion clarification (not on the slides):** The Riemann proof was [formally verified](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/). The Clay Mathematics Institute [noted on 4 December](https://www.claymath.org/news/millennium-prize-problems-update/) that the journey to rigorous human understanding will be arduous. Formal verification shows that a checker accepts each step from stated definitions and axioms; it does not by itself explain why the result is true, and the checked statement must still be the intended one. Treat the OpenAI manuscripts as claims awaiting review and the Zhang item as an unreviewed preprint.

For specification, the question is the same at any scale: what exactly was stated, what checked it, and what remains unestablished.

- Compare a particular occupied-square Rust test with a machine-checked theorem about the corresponding Lean function.
- Identify the occupied-square rule, its premise, and the rejection and unchanged-board result. A separate Rust implementation requires separate evidence linking it to the verified behavior.
- Inspect proof claims, assumptions and artifacts rather than inferring verification from a diagram or a chart.
- Use the coordinate extension of a line segment and Agent Role ontology examples to distinguish illustrative instances from general theorems and explicit assumptions from derived consequences.

## Slides 9–13 — Figma and visual specification

Translate a generated checkers prototype's visible defects into observable acceptance criteria (for example, the board has eight equal rows and columns of square cells). Compare the revised output and verify gameplay separately; visual appearance is not proof of behavioral correctness. Inspect and export the prototype where available.

## Slides 14–20 — Data delivery workflow and component specifications

Use the legacy BizTalk workflow, which delivers data from one organization's databases to another on demand, and the synthetic prototype to trace message intake, mapping, lookup, correlation and delivery. Connect each required behavior to a testable requirement, ownership and evidence. Distinguish observed runs, tests and OpenSpec validation from design targets.

Slide 17 corrects a generated design that placed a full stack at every site: the data stays on the source systems, with a middle tier in a Connecticut data center, a Philadelphia backup and a Texas site for problems affecting the East Coast. Define the system boundary and failover requirements before choosing technology.

The class then asks for more open technology, reviews Camel, Quarkus, OpenJDK and PostgreSQL, and derives component specifications for intake and checkpointing, message mapping, lookup and reply correlation, delivery and reconciliation, workflow state and operator controls, and failover and workload management. Names blanked in the slide pictures stay generic.

## Slides 21–22 — From a whiteboard to component specifications

Use the visual workflow to distinguish product behavior in the approved specification from instructions about how agents should work. Derive wallet and store obligations from the whiteboard case. A lost reply should not cause duplicate debits, payments, stock decrements or handoffs; specify the shared acceptance check and interface responsibilities.

## Slide 23 — Homework: Proving an Algorithm with Lean

Use Claude Code to specify an algorithm that counts occupied squares on a Tic-Tac-Toe board and express it in Lean. Prove:

- **Loop invariant:** The running count equals the number of occupied squares examined so far.
- **Termination:** The algorithm eventually finishes.
- **Correctness:** The final count equals the number of occupied squares on the board.

Run Lean to verify the proofs. Have Claude Code explain them, then read and understand the explanation.

**Deliverables:** Working Lean installation, algorithm specification, Lean model, verified proofs and an explanation of the results.

**Instructor guidance:** Use an explicit iteration state (or its recursive equivalent) with a count and remaining squares, and a decreasing measure to establish termination. Require a machine-checked proof without admitted proof obligations. The Lean theorem establishes the property of the defined algorithm; it does not automatically prove a separately written Python or Rust game. A claim about that implementation requires a demonstrated conformance/refinement bridge. The assignment targets specification and interpretation of proof, not hand-coding Lean.

## Evidence and continuity

The original and expanded Word notes cover all 23 slides, including the homework. The final deck is authoritative for the assignment. See [Class 14](../class_14/lecture_14_specifying_agentic_ai.md) for the adaptive CodeFlow case, reusable component documentation and the semester project.

**From the syllabus, not presented in this deck:** the Week 13 entry also lists an integrated GitHub Actions pipeline, a rejected faulty proof, a requirement-to-proof link, study of BPMN with Flowable and introduction of the research-tool project. This companion adds no assignment.

This Markdown is a companion summary based on the noted sources, not a verbatim transcription.
