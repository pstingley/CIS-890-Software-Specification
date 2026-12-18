# CIS 890 — Class 15: Agentic Team Development with BMAD

**Instructor:** Patrick Stingley  
**Source:** [Final Class 15 presentation (38 slides)](../../slides/class_15/CIS_890_Class%20-%2015%20Final.pptx)  
**Course:** Software Specification in the Age of Agentic Software Engineering

## Purpose and learning outcomes

Use a multi-role agentic workflow to develop, review, refine and maintain software specifications and acceptance evidence. The instructor demonstrates BMAD by developing a real-time visualizer of agent roles, messages and workflow activity. The course emphasis is specification quality and evidence, not manual implementation.

By the end of the session, students should be able to (companion synthesis; the slides state no outcomes):

- Explain why distinct stakeholder, architecture, security, implementation, QA and configuration-management perspectives improve specification review.
- Trace requirements through role-owned artifacts, controlled handoffs, verification and release decisions.
- Explain how an agent's instructions and decision criteria affect the resulting specification and architecture.
- Select verification techniques according to the requirements, language, risk and cost; distinguish evidence coverage from an indiscriminate tool checklist.
- Explain how independent review and human approval complement automated checks.

## Slides 1–5 — BMAD and multi-perspective specification

BMAD is introduced as a multi-agent development framework. In this course it can work from an OpenSpec specification, rather than requiring a completely separate specification process. Different roles contribute distinct knowledge, priorities and evidence. Multiple personas are intended to reduce single-perspective reasoning, but they do not guarantee independence or eliminate correlated errors.

The instructor's visualizer demonstration makes role interactions, messages and contributions observable. In professional settings, analogous roles may be filled by people, agents, or combinations of both; the means of communication and oversight depend on the organization.

## Slides 6–10 — Starting BMAD, roles, orchestration and Party Mode

- Slide 6 starts BMAD by typing `WT`, which runs BMAD's change walkthrough. The screenshot shows an instructor demonstration on Tic-Tac-Toe: a specification (`SPEC.md`), a build whose review pass found and fixed eight issues, 19 reported passing unit tests and one deferred item (the game-flow tests check result strings, not the board printed mid-game or whose turn it is). The deferred item is a useful example of tests that do not yet cover the specification.
- Identify roles missing from a development-only team, especially project management, security and configuration management.
- Follow artifacts from one role to the next. Outputs should be persistent, identifiable and suitable for review.
- Distinguish role-based orchestration from concurrency: multiple personas can operate in one session; separate processes or sessions are not implied by the number of roles.
- Use Party Mode to surface differing perspectives: ambiguous requirements, feasibility, constraints, user value, testability, dependencies and sequencing.

The roster, activities and commands below describe the instructor's configured course team, not a guarantee about all BMAD releases or modules.

## Slides 11–22 — Instructor's eleven-role team

| Role | Responsibility | Key artifacts and handoffs |
| --- | --- | --- |
| Alice — Project Manager | Funding, enterprise alignment, integrated risk, milestone decisions | Charter, cost estimate, sponsor brief, risk register; uses Grace's forecast and makes go/no-go decisions. |
| Bob — Business Analyst | Market, domain, user and technical research | Cited research, product brief, PRFAQ; brief feeds Carol and Alice. |
| Carol — Product Manager | Validated requirements, scope and acceptance criteria | PRD, epics, stories, changes; incorporates Frank's security requirements and feeds Dave, Eve and Judy. |
| Dave — UX Designer | Describe appearance and interaction behavior from user needs | DESIGN.md and EXPERIENCE.md; inform architecture and implementation. |
| Eve — System Architect | Select technical architecture and design contracts | Architecture spine and readiness review; satisfies security and enterprise gates. |
| Frank — Security Engineer | Threat model, abuse cases, security requirements and release security review | Threat model, requirements, gates and security sign-off; feeds Carol and Judy. |
| Grace — Scrum Master | Plan, size, sequence and forecast approved work | Sprint status, story handoffs and forecast ranges; supplies Alice without assuming budget authority. |
| Ivan — Senior Software Engineer | Implement approved stories using test-first development | Code, tests, story specification and deferred-work record; works from the approved requirements and test regime. |
| Judy — QA Engineer | Select requirement-driven verification and identify evidence gaps | Test regime, traceability, tests and CI workflow; provides evidence independently of implementation decisions. |
| Michael — Technical Writer | Audience-appropriate, checked documentation | User/developer docs, Doxygen reference, Word versions of specifications and release notes. |
| Olivia — Configuration Manager | Identification, change control, status accounting and audit | Configuration register, audit evidence and approved release baseline; does not tag or push without authorization. |

### Verification tool selection (Slide 20)

The available toolbox includes Ruff, pytest, pytest-bdd, Cucumber.js, Deal, cargo test, Kani, Alloy, TLC/TLA+, Quint, CZT, Lean 4 and GitHub Actions. Judy should choose tools that are applicable and proportionate, identify the requirements covered by each, and explain significant exclusions. Routine inexpensive checks can run regularly; model analysis and proof are selected for the specific properties and risks that warrant them. Trace each requirement to evidence and record the remaining limitations. This describes the team's decision process, not a requirement to use every tool on every project.

## Slide 23 — Control gates

The configured release workflow requires Frank's security sign-off, Olivia's functional and physical audit, and Alice's go decision before Olivia creates the release baseline with approval. Architecture receives security and enterprise review. Implementation review includes the Blind Hunter, Edge Case Hunter, Verification Gap and Security Hunter roles described in the demonstration. Distinguish a prescribed review gate from evidence that a gate was actually executed and enforced.

## Slides 24–25 — Tuning agent instructions

The visualizer case exposes how role-specific heuristics can steer outcomes. Eve initially selected SQLite; the instructor reports unnecessary overhead for the use case and revised her instructions to choose technology by fitness to need, rather than by popularity, age or apparent simplicity. Dave was directed to use screen space effectively. Judy was given discretion to select suitable verification tools instead of requiring all available tools.

Slide 25 shows an illustrative, risk-based verification strategy:

| Check | When it runs |
| --- | --- |
| Ruff and static analysis | Every code change |
| pytest and cargo test | Every change or commit |
| Integration and acceptance tests | Commits and pull requests |
| Alloy, TLA+ and TLC | Relevant specification or model changes |
| Lean and formal proofs | Critical proof obligations or affected changes |

The chart's bar lengths represent how often each check runs, not measured cost, effectiveness or mathematical rigor.

Treat these as case-study observations and design choices: require evidence for any performance claim and revisit choices if requirements change. Preserve the separation between authorized objectives and an agent's discretion over how to meet them.

## Slides 26–29 — Visualizer project setup and requirements

The instructor demonstrates starting a standalone project from a Windows PowerShell terminal in VS Code:

```powershell
Set-Location ..
New-Item -ItemType Directory -Path Bmad_Visualizer
code -n .\Bmad_Visualizer

node --version
uv --version
git --version

npx.cmd bmad-method install -m method -t claude-code -y
```

These are classroom demonstration commands; consult the supplied course environment and installed BMAD release for exact syntax. The `git --version` command uses two ordinary hyphens in this companion document.

Open a fresh Claude Code session, run the demonstrated setup and request project context (the slide shows `/bmad setup` and “Run bmad-project-context to set up AGENTS.md for this repo.”). The instructor supplies a customized team and test-driven-development instructions.

The initial specification discussion asks for:

- A real-time, browser-based visualization of actual BMAD role activity, messages and document/function codes.
- A standalone, primarily Python project; the instructor's initial technology choice was FastAPI, WebSockets and Cytoscape.js.
- Separation of duties: the developer must not change other roles.
- Carol as the designated acceptance-criteria authority, with enforcement checks rather than prose alone.

The technology and visualization details are the recorded initial demonstration requirements; verify the actual implementation and container documentation before assuming they are all released features.

## Slides 30–36 — From ConOps and SPEC.md to reviewed prototype

- Review the proposed development sequence, system description, ConOps and SPEC.md.
- Use independent review of specifications (the instructor uses ChatGPT to review Claude's draft), then have the human evaluate the findings before accepting changes.
- Recognize that humans and models can both overlook omissions. Independent review is a source of findings, not a substitute for acceptance responsibility.
- Compare proposed prototype layouts against the specified needs; inspect the working demonstration, workflow and Gantt view with dependencies, time and token consumption.
- Use the screenshots and live demonstration as evidence of observed behavior, not proof that every requirement has passed.

Screenshots and visual demonstrations are retained in the source presentation; this companion explains their teaching purpose rather than reproducing unseen image-only text.

## Slides 37–38 — Controlled change, semester-project progress and closeout

The instructor demonstrates using GitHub issues and notifications to solicit human decisions, record approved changes and keep the specification synchronized. In a real workflow, identify the actual GitHub account used for assignment, keep credentials and permissions separate, and retain the issue and decision history as configuration-management evidence.

The final slide requests a semester-project progress report and discussion of remaining problems. The visualizer dashboard is intended for the student container; the presentation is not independently verified evidence of every container feature.

## From the syllabus, not presented in this deck

The requirements in this section come from the [canonical syllabus](../../admin/syllabus/CIS_890_Software_Specification_Syllabus_Final_2026_12_18.docx) and the Class 14 assignment. Slide 38 asks only for progress and questions.

### Semester project

The Class 14 assignment is the specification of an agentic research assistant. The canonical syllabus assesses using OpenSpec or BMAD to specify, build and test an agentic research assistant. Students should demonstrate the working system, explain the specification, and describe the verification methods chosen, reasons for selection, and results. Keep the specification as the primary artifact; an agent-assisted build checks its usefulness and precision.

### Week 15 exercise, review and defense

The syllabus separately lists a Class 15 exercise to load and test BMAD and try its workflow on Tic-Tac-Toe. The Visualizer is the instructor's demonstration; it does not replace the student's exercise or the integrated toolkit requirements.

For Week 15 independent review and individual defense, the syllabus requires students to retain a final versioned toolkit, independent review, replayable evidence, an interpreted counterexample, an implementation nonconformance case, and an individual language/reasoning defense. Defend an accept/revise/reject decision and explain the scope of relational, temporal, contract, acceptance and proof evidence. A functioning demonstration alone is insufficient.

## Sources within this repository

- [Class 14 lecture and semester-project instructions](../class_14/lecture_14_specifying_agentic_ai.md)
- [Canonical syllabus](../../admin/syllabus/CIS_890_Software_Specification_Syllabus_Final_2026_12_18.docx)
- [Course index](../../README.md)

## Editorial note

This is a companion and synthesis of the final 38-slide presentation and syllabus, not a verbatim transcript. Slides 24–25 contain repeated configuration-manager presenter notes that do not describe their visible agent-tuning content and are not repeated here.
