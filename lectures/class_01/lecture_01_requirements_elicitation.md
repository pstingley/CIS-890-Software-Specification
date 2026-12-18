# CIS 890: Software Specification in the Age of Agentic AI

| Phase | Module | Lecture | Date |
| :--- | :--- | :--- | :--- |
| **Phase 1:** Foundations Through Experience | **Module 1:** Requirements Elicitation & First Agentic Implementation | **Lecture 1:** Requirements Elicitation, User Star, and First Agentic Implementation | Week 1 (TBD) |

> **Grounding Note:** Slides 1–10 preserve Patrick Stingley's canonical `CIS_890_Class_1_Syllabus_Requirements_10_27_2026.pptx` bullets verbatim. Slides 11–13 preserve non-overlapping conceptual slides from legacy `Class 1.pptx` (`[LEGACY SUPPLEMENT — Confirm Retention/Removal]`, with typos noted in Speaker Notes).

---

## Slide 1: Software Specification in the Age of Agentic AI
### CIS 890 - Lecture 1
* Class 1: Requirements elicitation → prioritization → implementation
* Today: discover requirements, set up the tools, and commission a tic-tac-toe game.

**Speaker Notes:**
Welcome to CIS 890. Frame the entire semester around a systems-analyst and systems-engineer perspective: before asking an AI agent to write code, an engineer must discover obligations, make priorities explicit, and define what counts as acceptance evidence. Preview today's arc—we will run a live requirements brainstorm, prioritize tradeoffs, stand up the development environment, and commission an intentionally informal tic-tac-toe baseline.

---

## Slide 2: A coding agent is not a requirements analyst
### CIS 890 - Lecture 1
* The agent can implement quickly—even when the request is ambiguous.
* Stakeholders describe needs, constraints, and priorities; engineers identify the system obligations.
* Different plausible implementations may satisfy different unstated assumptions.

**Speaker Notes:**
Emphasize why agentic speed amplifies requirements defects rather than hiding them: a coding agent will happily fill every silence in a prompt with plausible guesses and ship runnable code in minutes. Distinguish the stakeholder's role (expressing goals and constraints) from the analyst/engineer's role (turning those needs into unambiguous obligations). Foreshadow Week 2: when everyone builds tic-tac-toe from sparse prompts, those silent assumptions will show up as divergent implementations.

---

## Slide 3: How we elicit requirements
### CIS 890 - Lecture 1
* Identify stakeholders and the problem they need solved.
* Ask about outcomes, scenarios, constraints, exceptions, and unacceptable behavior.
* Separate needs and mandatory behavior from interface or architecture choices.
* Record open questions; do not silently turn assumptions into requirements.

**Speaker Notes:**
Walk through disciplined elicitation habits anchored in Wiegers & Beatty Chapter 1. Push students to probe failure modes and unacceptable outcomes—not just happy-path features—and to resist jumping straight to UI widgets or tech stacks before stating what the software must accomplish. Stress the final bullet as a semester-long invariant: unresolved decisions belong in an explicit open-questions register, never silently hardcoded as facts.

---

## Slide 4: User Star: constrained prioritization
### CIS 890 - Lecture 1 — STAR OF USER NEEDS (SUN)
* Robustness and Maintainability
* Low Cost
* Delivery Speed
* Provability
* User Friendliness
* 25 points total across five axes (0–10 each).
* Which tradeoffs should shape tic-tac-toe?

**Speaker Notes:**
Introduce the instructor's Star of User Needs (SUN) diagram as a forced-tradeoff instrument: students have exactly 25 of 50 possible points to distribute across the five axes (0–10 per axis, where Delivery Speed 10 = soonest and Provability covers testability and documentation). Because you cannot score 10 on everything, students must confront real engineering tensions—for instance, sacrificing Delivery Speed or Low Cost to raise Provability or Robustness. Have students record their Week 1 allocation so they can revisit and critique it in Week 4.

---

## Slide 5: Tic-tac-toe: what do we actually want?
### CIS 890 - Lecture 1
* Who plays: two people, one person versus computer, or both?
* What is a legal move? What happens when a square is occupied?
* How do we detect a win, a draw, and the end of a game?
* What should restart, replay, or undo do?
* What devices, interfaces, and accessibility needs matter?

**Speaker Notes:**
Use a deceptively familiar domain—tic-tac-toe—to prove how much ambiguity hides inside a "simple" prompt. Walk the room through each question and note how quickly people disagree on computer opponents, input validation, board indexing, turn retention after invalid moves, and CLI vs. web interfaces. Capture the group's answers live without forcing premature consensus.

---

## Slide 6: Class brainstorm: capture the uncertainty
### CIS 890 - Lecture 1
* Candidate requirements: statements we think may be mandatory.
* Assumptions: choices we have not confirmed.
* Open questions: decisions that require a stakeholder.
* Acceptance examples: observable outcomes that would demonstrate success.

**Speaker Notes:**
Sort the live brainstorm directly into these four buckets so students practice epistemic hygiene from day one. Show how an unconfirmed guess ("3×3 grid, X goes first") starts as an assumption until a stakeholder confirms it as a requirement, while concrete test cases ("selecting an occupied square leaves board and turn unchanged") become acceptance examples. Students must commit their brainstorm record as part of Week 1's deliverable.

---

## Slide 7: System specification vs. software specification
### CIS 890 - Lecture 1
* System: actors, boundaries, external interactions, allocated responsibilities.
* Software: behavior, interfaces, data, error handling, and constraints allocated to software.
* A statement about the game is not automatically a complete software requirement.

**Speaker Notes:**
Draw the boundary between the whole system (users, hardware, OS, runtime, network, external services, and allocated duties) and the software component operating inside it. Explain that saying "the game is fair" or "two people can play" is a high-level system statement—not yet a verifiable software obligation specifying inputs, state transitions, and error handling. This distinction lays the foundation for formal requirements allocation in Week 5.

---

## Slide 8: Set up your development environment
### CIS 890 - Lecture 1
* Install/configure VS Code and Git; sign in to GitHub.
* Activate Claude Pro / Claude Code and connect it to VS Code.
* Follow the VSCode Cookbook; record tool versions and environment.
* Create a repository; never commit credentials or secrets.

**Speaker Notes:**
Guide students through `VSCode Cookbook.txt` to stand up VS Code, Git/GitHub, Python virtual environments, and Claude Code. Remind them that reproducibility starts with recording exact OS, Python, editor, and extension versions in their repo—and that `.env` files, API keys, and credentials must stay out of version control via `.gitignore`. *(Instructor note: clarify whether Docker/DevContainer setup also starts in Week 1 per the Nov 30 Topic Map or waits until Week 9.)*

---

## Slide 9: Assignment: vibe-code tic-tac-toe
### CIS 890 - Lecture 1
* Use your own prompts to commission a runnable game.
* Test it yourself, including a win, draw, invalid move, and restart.
* Commit the source, instructions, and a short README to GitHub.
* Submit the original prompt, significant follow-ups, environment, and observed behavior.
* Do not try to converge on one common implementation yet.

**Speaker Notes:**
Explain that this opening assignment is a controlled baseline experiment, not yet the formal specification standard. Each student independently vibe-codes a runnable tic-tac-toe game, manually tests four core behaviors (win, draw, invalid move, restart), and commits source, README, prompt history, environment record, and observed results to GitHub. Emphasize the final bullet: leaving implementations divergent is deliberate so Week 2 has rich empirical evidence of how ambiguity drives behavioral drift.

---

## Slide 10: Next class: recover what you built
### CIS 890 - Lecture 1
* Compare the different games: what differs, and why?
* Recover specifications from observed implementations using OpenSpec.
* Distinguish intended requirements, agent assumptions, and design freedom.
* Rebuild from an approved SPEC.md in a common environment.

**Speaker Notes:**
Preview the Week 2 experiment: students will compare their divergent Week 1 implementations, use OpenSpec to reverse-engineer what the code actually does, apply RFC 2119 vocabulary during specification review, and commission a clean-room rebuild from the approved `SPEC.md` alone. Close by reminding students to preserve their Week 1 commit untouched as baseline evidence.

---

## Slide 11: [Legacy Supplement — Class 1.pptx] Specification Hierarchy (SyRS, SRS, Architecture, Design)
### CIS 890 - Lecture 1 (Legacy Deck Supplement — Confirm Retention)
* System Requirements Specification (SyRS)
* Software Requirements — Software requirements are the individual needs and constraints the software must satisfy.
* Software Requirements Specification (SRS) — A software specification is the organized description that makes those requirements precise enough to implement and verify.
* Software Architecture – breakdown of software
* Design Specification – Detailed software design spec.
* Software specifications are a component of a System Specification. They are a part of the system, so the system's description is essential to the Software specification. The software will be different if it runs on a mainframe, PC, or mobile device. Having a firm system spec is very helpful, but often iteratively defined. The System Spec defines the following for the system: required behavior, interfaces, qualities, and constraints.

**Speaker Notes:**
Use this supplemental breakdown if students need explicit terminology mapping from SyRS down to SRS, Software Architecture, and Detailed Design Specification. Point out how hardware and deployment context (mainframe, PC, mobile, browser, cloud, distributed) directly shape software obligations even for an identical game like tic-tac-toe. *(Note: legacy `Class 1.pptx` contains the typo `"System Spefication"`, normalized here in notes.)*

---

## Slide 12: [Legacy Supplement — Class 1.pptx] Target Platform, Operations & Model Selection Budget
### CIS 890 - Lecture 1 (Legacy Deck Supplement — Confirm Retention)
* **Platform:** host hardware, operating system, network, deployment
* **Operations (Dependencies):** Model service, search service, data stores, credentials, tool providers
* **Operations (Lifecycle):** Monitoring, updates, recovery, ownership, recurring cost — All of these affect the Software Specification
* **Model Selection & Cost:** Capability (Is it smart enough? Is it the right kind of model? Can it choose tools? Follow constraints? Recover from Failures?), Cost (Measure the entire run: all model calls, tool calls, and retries), Latency (How long does a run take?), Model Testing (Different models may have to be tested to determine efficacy), Context Window (Treat this as a budget)

**Speaker Notes:**
Connect whole-system constraints to AI-enabled software early: platform, external services, operational lifecycle, and model selection (capability, full-run cost, latency, empirical testing, and context-window budget) are first-class specification inputs. *(Note: legacy `Class 1.pptx` duplicates the model-selection slide with a `"Model SelectionCy"` header typo and overlaps with Week 3's Chapter 2 deck—recommend keeping this light as a preview in Week 1 and teaching the worked cost calculation in Week 3.)*

---

## Slide 13: [Legacy Supplement — Class 1.pptx] What Is Agentic AI & Course Roadmap
### CIS 890 - Lecture 1 (Legacy Deck Supplement — Confirm Retention)
* Agentic AI is AI that makes its own plans, then executes them.
* Course progression (legacy 7-step list): (1) get Claude Code working in VSCode with GitHub and write a simple program, (2) load OpenSpec and reverse engineer that program, (3) write that program with OpenSpec and compare results, (4) write an Agent, (5) write a Specification Workbench, (6) write a research tool, (7) Bmad.

**Speaker Notes:**
Flag clearly that this 7-step list reflects the earliest course roadmap (`Class 1.pptx`) prior to the `v7` (`27 Oct`) and `30 Nov` formal-methods revisions (`Alloy`, `TLA+`, `Deal`, `Lean 4`). If retained as a quick high-level motivation slide, update the roadmap bullets to match the harmonized 15-week schedule so students do not mistake the course for a pure agent-coding workshop.

---

## First-Pass Readings (Seed List for Perplexity RLC Open-Access Search)

### Currently Cited in Syllabus / Slides
* **Wiegers, K., & Beatty, J. (2013).** *Software Requirements* (3rd ed.), Microsoft Press — Chapter 1. `[CLOSED / PAID — Seek Open-Access Equivalent via RLC]`
* **Instructor Course Artifacts:** Harmonized CIS 890 Syllabus, Star of User Needs (SUN) diagram, `VSCode Cookbook.txt`. `[COURSE-PROVIDED]`

### Candidate Open-Access Replacements & Supplements `[VERIFY VIA PERPLEXITY RLC]`
* **NASA Systems Engineering Handbook (NASA/SP-2016-6105 Rev2, Section 4.1–4.2 — Stakeholder Expectations & Technical Requirements Definition):** Public-domain U.S. government reference covering stakeholder elicitation, ConOps, and system-to-subsystem requirement allocation.
* **ISO/IEC/IEEE 29148 Overview & Open Requirements Engineering Lecture Notes (e.g., university open courseware / SWEBOK v4 Chapter 1 — Software Requirements):** Open-access standards-aligned taxonomy distinguishing system requirements, software requirements, and design constraints.
* **Git / GitHub Documentation & VS Code Python Environment Guide:** Official open-access documentation supporting reproducible repository setup and secret hygiene (`.gitignore`).
