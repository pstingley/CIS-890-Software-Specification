# CIS 890: Software Specification in the Age of Agentic AI

| Phase | Module | Lecture | Date |
| :--- | :--- | :--- | :--- |
| **Phase 1:** Foundations Through Experience | **Module 2:** Recover a Specification, RFC 2119 & Agent Foundations | **Lecture 2:** Specifications, Implementation Variability, and the Agentic Mental Model Shift | Week 2 (TBD) |

> **Grounding Note:** Integrates all 48 slides of `Week_2_Specifications_and_Agents.pptx` verbatim (Slides 13–42 correspond 1-to-1 with `Chapter_1_Intro_to_Agents.pptx`, Slides 1–30). To fit a 75–90 minute lecture cleanly, Slides 1–12 and 43–48 govern the live specification workshop while Slides 13–42 can be selectively paced in class with remaining slides assigned as structured notes.

---

## Slide 1: Specifications and implementation variability
### CIS 890 - Lecture 2
* Recovered specifications and a fresh implementation
* Patrick Stingley — Chapter 1 agent lesson integrated

**Speaker Notes:**
Connect last week's informal tic-tac-toe experiment to today's core engineering cycle: recovering specifications from existing code, applying RFC 2119 requirement strength, rebuilding cleanly from an approved `SPEC.md`, and introducing our first enabling agent-architecture lesson. Clarify what we will demonstrate live versus what students will execute asynchronously before Week 3.

---

## Slide 2: Week 2 learning outcomes
### CIS 890 - Lecture 2
* **Compare:** Classify differences among the Week 1 tic-tac-toe implementations.
* **Specify:** Recover behavior and review requirements using explicit evidence.
* **Rebuild:** Implement from an approved SPEC.md and evaluate conformance.
* Agent architecture helps explain the tools used for this work.

**Speaker Notes:**
Anchor Week 2 squarely in software specification—agent architecture is enabling context, not a detour. Stress a critical mindset shift: two programs having different source files does not prove their specifications or observable behavior disagree.

---

## Slide 3: The Week 1 comparison
### CIS 890 - Lecture 2
* **Common task:** Students received a sparse task to build tic-tac-toe.
* **Actual choices:** Interfaces, opponents, dependencies, and session behavior may differ.
* **Evidence:** Compare observed results alongside original prompts and environments.
* Describe what happened before deciding what should happen.

**Speaker Notes:**
Run a live comparison of two or three Week 1 student submissions using identical test inputs, inspecting their original prompts and environments alongside runtime behavior. Model empirical discipline: record what each program actually did before arguing about what it should have done.

---

## Slide 4: Classifying a difference
### CIS 890 - Lecture 2
* **Permitted choice:** Different implementations satisfy the same stated obligation.
* **Missing intent:** An important behavior was never specified or remains ambiguous.
* **Violation:** Observed behavior contradicts an explicit requirement.
* An implementation difference is not automatically a defect.

**Speaker Notes:**
Give concrete tic-tac-toe examples for each category: using a list versus a dictionary is permitted design freedom; one-player versus two-player reflects missing intent; switching turns after an invalid move is a violation only if a stated requirement prohibits it. This three-way taxonomy prevents students from confusing stylistic variation with nonconformance.

---

## Slide 5: What becomes authoritative
### CIS 890 - Lecture 2
* **Observed:** Behavior recovered from the existing implementation.
* **Intended:** Behavior the engineer wants the software to provide.
* **Approved:** Reviewed requirements accepted for the reconstruction.
* Keep these categories separate during reverse engineering.

**Speaker Notes:**
Warn against the classic reverse-engineering trap: an AI recovering docs from code will faithfully document an existing bug as observed behavior, and an uncritical reviewer will accidentally canonize that bug as an approved requirement. Every recovered clause requires an explicit human disposition—preserve, revise, or mark unresolved—with recorded rationale.

---

## Slide 6: RFC 2119 requirement vocabulary
### CIS 890 - Lecture 2
* **MUST or SHALL:** An absolute requirement — *The game MUST reject an occupied-square move.*
* **SHOULD:** A recommendation with carefully considered exceptions — *The game SHOULD explain why a move was rejected.*
* **MAY:** A permitted optional capability — *The game MAY offer another round.*
* RFC 2119 defines requirement strength, not a complete specification method.

**Speaker Notes:**
Introduce RFC 2119 (Request for Comments) as the standard vocabulary for normative strength, including `MUST NOT` / `SHALL NOT` (prohibition) and `SHOULD NOT` (recommended prohibition with justified exceptions). Clarify that `MUST` and `SHALL` are synonymous in RFC 2119—not hierarchical ranks—and that keywords alone never make a vague requirement testable.

---

## Slide 7: A verifiable requirement clause
### CIS 890 - Lecture 2
* **Condition:** The selected square already contains a mark.
* **Obligation:** The software MUST reject the attempted move.
* **Observable result:** The board and current player remain unchanged.
* A keyword alone does not resolve ambiguity.

**Speaker Notes:**
Show why `"The game must work well"` is still useless despite containing `MUST`. Walk through the anatomy of a checkable clause: explicit trigger condition, normative obligation, and observable state effect—and ask whether error messaging or display side effects need separate clauses.

---

## Slide 8: Requirement scenarios
### CIS 890 - Lecture 2
* **Given:** A board with an occupied square and X as the current player.
* **When:** X attempts to select that occupied square.
* **Then:** The move is rejected; board and player state are unchanged.
* Link the scenario to a requirement identifier.

**Speaker Notes:**
Introduce Given/When/Then scenarios as traceable acceptance evidence tied directly to requirement IDs (previewing executable Gherkin in Week 11). Remind students that one scenario illustrates a case—blank input, out-of-range moves, terminal boards, and quit commands each demand their own checks—and a finite scenario set is evidence, not exhaustive proof.

---

## Slide 9: Reverse engineering with OpenSpec
### CIS 890 - Lecture 2
* **Recover:** Describe the behavior and structure already present in the project.
* **Reference:** Link claims to source locations and observed results.
* **Limit:** Identify missing evidence and unresolved assumptions.
* Documentation recovery must preserve the original implementation.

**Speaker Notes:**
Demonstrate documentation-only reverse engineering in a controlled copy or branch using the course-tested OpenSpec workflow. Emphasize that the recovery pass must never edit source code or tests, and must keep static code inspection distinct from runtime observations.

---

## Slide 10: The recovered artifacts
### CIS 890 - Lecture 2
* **Proposal:** Why this documentation change is being performed.
* **Specification:** What the existing software does and what is intended.
* **Supporting record:** Architecture notes, tasks, README, and known issues as applicable.
* Read each artifact according to its role and authority.

**Speaker Notes:**
Map OpenSpec's generated files (`proposal.md`, capability specs, `design.md`, `tasks.md`) alongside the root `SPEC.md` required for isolated reconstruction. Note that directory layouts can evolve across tool versions, so focus on each artifact's authority rather than memorizing folder names.

---

## Slide 11: Review before reconstruction
### CIS 890 - Lecture 2
* **Inspect:** Check recovered claims against source and recorded behavior.
* **Resolve:** Decide intended behavior and resolve important ambiguity.
* **Baseline:** Approve and commit the SPEC.md used for rebuilding.
* An agent-produced specification is a candidate until reviewed.

**Speaker Notes:**
Reinforce the human gatekeeper role: never blindly accept an agent-drafted specification. Require every student to verify recovered claims against code/runtime logs, record explicit decisions where intended behavior diverges from observed behavior, and freeze the approved `SPEC.md` under version control before rebuilding.

---

## Slide 12: The reconstruction experiment
### CIS 890 - Lecture 2
* **Fresh workspace:** Provide SPEC.md and declared environment constraints without old source.
* **Same specification:** Let the coding agent implement against the frozen requirements.
* **Shared checks:** Apply equivalent behavioral cases to both versions.
* Report ambiguity instead of silently changing the specification.

**Speaker Notes:**
Set up the clean-room rebuild discipline: open a brand-new folder and fresh agent session with zero access to Week 1 source or tests, supplying only the frozen `SPEC.md` and environment constraints. Keep shared behavioral checks outside the agent workspace so both versions are evaluated symmetrically.

---

## Slide 13: The mental model shift (Mishra, Ch. 1, pp. 3–18)
### CIS 890 - Lecture 2 — Choosing where autonomy belongs
* Chapter 1: The Mental Model Shift — Graduate lesson with instructor notes
* Reading supplies distinctions and examples; course extensions turn them into specification decisions.

**Speaker Notes:**
Transition into the first of three enabling agent-architecture lessons based on Nitesh Mishra's *The Agentic Engineer* Chapter 1 (paraphrased concepts paired with explicit CIS 890 specification extensions). Remind students to view every agent concept through an analyst's lens: what authority, state, and exit criteria must be specified?

---

## Slide 14: Learning outcomes (Agent Architecture Lesson 1)
### CIS 890 - Lecture 2 — Course extension
* **Classify:** Distinguish scripts, pipelines, chatbots, and agents.
* **Justify:** Explain where a task needs adaptive action selection.
* **Specify:** Define success, authority, state, oversight, and limits.
* Deliverable: a justified architecture choice and a one-page specification.

**Speaker Notes:**
Pose the opening diagnostic question to the room: *"Is your tic-tac-toe game an agent just because Claude Code helped write it?"* Use their answers to separate development-time AI assistance from runtime product architecture.

---

## Slide 15: Agent concepts predate language models
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 3–4
* **Earlier research:** Autonomy, reaction, social interaction, and proactive goals shaped agent terminology.
* **Language models:** Large language models (LLMs) brought flexible language-based decisions.
* **Practical tooling:** Reasoning with action and structured tool calls made adaptive loops easier to build.
* The chapter connects earlier agent research to modern LLM systems.

**Speaker Notes:**
Contextualize modern LLM agents within classical AI lineage (Wooldridge & Jennings, BDI architectures, ReAct, function calling, AutoGPT) as a selected historical thread rather than an exhaustive history. Emphasize that importing an "agent framework" does not by itself make a software system agentic.

---

## Slide 16: The software autonomy spectrum
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 4–7
* **Script:** Control = Defined transformations | Typical specification focus = Inputs, outputs, validation
* **Pipeline:** Control = Developer-defined stages and branches | Typical specification focus = Stage interfaces and failure handling
* **Chatbot:** Control = User-directed dialogue | Typical specification focus = Response quality and context
* **Agent:** Control = Adaptive action selection within limits | Typical specification focus = Goals, authority, state, and exits
* Runtime action selection is the key distinction in this chapter.

**Speaker Notes:**
Walk across the four-row autonomy taxonomy and stress classifying the actual control structure rather than marketing labels—a chatbot UI can front a full agent, and a fixed pipeline can invoke nondeterministic LLMs. More autonomy is not automatically better; it increases specification and verification burden.

---

## Slide 17: Scripts and pipelines
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 5–6
* **Script:** A defined transformation processes input into output. Example: extract and validate invoice fields.
* **Pipeline:** Defined stages process intermediate data. Example: retrieve documents, summarize, and format.
* A model call inside a fixed workflow does not establish adaptive control.

**Speaker Notes:**
Illustrate with invoice extraction and a fixed three-stage research pipeline: even with developer-coded branches and retries, the developer—not the model—decides the next step. Also caution against assuming that a fixed pipeline guarantees deterministic output when an LLM sits inside one of its stages.

---

## Slide 18: Chatbots and agents
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 6–7
* **Dialogue:** A user asks a question and receives generated text. The next turn usually follows user input.
* **Adaptive work:** The agent chooses an action, observes its result, and decides whether further work is needed.
* Tool availability alone does not show who controls execution.

**Speaker Notes:**
Clarify how Retrieval-Augmented Generation (RAG) can operate either as a fixed pipeline stage or as an agent-invoked tool depending on whether poor retrieval dynamically triggers a revised search strategy. Conversational UIs do not distinguish chatbots from agents; runtime control flow does.

---

## Slide 19: The agent feedback loop
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 6–7
* **Decide and act:** Use the goal and current state to select an action. Execute it within the available environment.
* **Observe and update:** Record the result and revise the state. Evaluate progress before another decision.
* Each observation can change the next action.

**Speaker Notes:**
Trace a research-query loop where weak search results prompt query refinement and re-evaluation. Highlight a crucial CIS 890 specification boundary: a model's proposal that "the task is done" is distinct from runtime exit rules and independent acceptance checks.

---

## Slide 20: Four properties in the chapter
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 7–10
* **Goal-directedness:** Works toward an objective | Spec question: What evidence establishes success?
* **Action autonomy:** Selects tools or approaches | Spec question: What actions are permitted?
* **Observation and adaptation:** Changes decisions after results | Spec question: What evidence justifies a new approach?
* **Persistent state:** Retains progress across steps | Spec question: What must the next step know?
* Goal-directedness, action autonomy, observation, and persistent state.

**Speaker Notes:**
Translate each of the author's four defining properties directly into a concrete requirements question. Clarify that within-run persistent state across loop iterations is essential to agency, whereas cross-session durable memory is a separate architectural choice.

---

## Slide 21: Goal-directedness
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 7–8
* **Objective:** Describe the outcome the agent should accomplish.
* **Success evidence:** Identify observations that establish the outcome.
* **Limits:** Identify what the agent may do while pursuing the objective.
* An output format alone does not establish task success.

**Speaker Notes:**
Contrast one-shot prompts with goal-directed debugging or investigation: a cleanly formatted report can still be factually wrong or incomplete. Press students to specify both what observable evidence certifies completion and who (or what runtime check) evaluates it.

---

## Slide 22: A goal specification for research
### CIS 890 - Lecture 2 — Course extension
* **Mission:** Compare two approaches using credible, relevant sources.
* **Completion:** Cover the agreed comparison criteria and link claims to supporting evidence.
* **Incomplete exit:** Report unanswered questions and preserve the evidence gathered so far.
* Completion requires evidence that the agreed task has been satisfied.

**Speaker Notes:**
Walk through this classroom example of specifying a research assistant. Stress two traps: a citation existing does not prove it supports the claim, and hitting a step or cost budget must yield an explicit incomplete/partial exit rather than a fabricated "complete" status.

---

## Slide 23: Autonomy over actions
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 8–9
* **Available actions:** Tools define capabilities the system can invoke.
* **Permitted actions:** Policies and authorization constrain capability use.
* **Observed actions:** Execution records show the choices and consequences of a run.
* Tool choice affects security, testing, cost, and debugging.

**Speaker Notes:**
Unpack this three-way distinction: exposing a tool schema makes an action *available*, runtime authorization governs what is *permitted*, and immutable logs record what was *observed*. A prompt or tool description is never an access-control boundary on its own.

---

## Slide 24: Observation and adaptation
### CIS 890 - Lecture 2 — Mishra, Ch. 1, p. 9
* **First observation:** Search results are inaccessible, irrelevant, or weak.
* **Revised approach:** Change the query or select another source.
* **New evidence:** Evaluate the new results before deciding what to do next.
* A useful adaptive step responds to evidence from the previous step.

**Speaker Notes:**
Paraphrase the chapter's earnings-search example (narrowing toward authoritative sources after weak initial hits), while reminding students that adaptation can also oscillate or diverge. Ask what concrete observation warrants another search versus halting.

---

## Slide 25: State across steps and sessions
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 9–10
* **Within a run:** Retain the goal, gathered evidence, attempted approaches, progress, and remaining resources.
* **Across sessions:** Decide whether later tasks need earlier context. Set retention according to the use case.
* Too little state repeats work. Excess state consumes context and can distract.

**Speaker Notes:**
Clarify that persistent state does not mean updating model weights—it means structured runtime state passed between steps. Explain the tradeoff between under-retained state (repeating failed searches) and bloated context (distracting attention and burning budget).

---

## Slide 26: A state contract for the class agent
### CIS 890 - Lecture 2 — Course extension
* **Required information:** Goal and comparison criteria; Source records and findings; Attempts and remaining budget
* **Update rules:** Record each result. Mark failed attempts. Preserve evidence when a run stops.
* **Isolation:** Keep one task's working state separate from unrelated tasks.
* State fields need defined meanings, update rules, and ownership.

**Speaker Notes:**
Show students how to specify state semantically by function before picking a storage backend (database, file, or memory). Emphasize recording failed attempts so the loop does not retry blindly, and isolating state across tasks to prevent cross-contamination.

---

## Slide 27: Four assumptions that cause trouble
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 10–12
* **A prescribed execution path** → Define allowed actions and trace actual choices.
* **Precise instructions ensure repeatability** → Evaluate outcomes over representative cases.
* **Agent security equals chatbot security** → Control direct actions and external instructions.
* **More autonomy always helps** → Justify autonomy against task needs and failure impact.
* The engineer must specify the operating boundaries and evaluate actual behavior.

**Speaker Notes:**
Walk through all four failure-inducing assumptions (noting the book's prose briefly says "three" before listing four numbered items). Ask students which assumption tempted them most during their Week 1 tic-tac-toe coding session.

---

## Slide 28: Execution boundaries
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 10–11
* **Traditional control:** Developer code defines the available branches and their conditions.
* **Agentic control:** The model selects a route through available actions. The system bounds that route.
* Clear constraints matter when an agent can choose consequential actions.

**Speaker Notes:**
Use the book's unintended-email scenario: if an email tool is wired up and instructions are ambiguous, the agent may fire off an external message without approval. Hammer home the CIS 890 rule: approval gates for consequential side effects must live in runtime code outside the prompt.

---

## Slide 29: Testing variable behavior
### CIS 890 - Lecture 2 — Mishra, Ch. 1, p. 11
* **Outcomes:** Evaluate correctness and task completion over representative cases.
* **Traces:** Inspect action sequences, failures, and resource use.
* **Oversight:** Use appropriate review for consequential actions.
* Low sampling temperature does not guarantee identical end-to-end runs.

**Speaker Notes:**
Pair distributional end-to-end evaluations with deterministic unit tests for parsers, authorization gates, tool wrappers, and termination rules. Emphasize that stochastic variance never excuses violating a mandatory (`MUST`) requirement.

---

## Slide 30: Action changes the trust boundary
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 11–12
* **Authority:** Identify which actions the agent can perform and under what conditions.
* **External content:** Treat retrieved pages and tool outputs as possible sources of hostile instructions.
* **Consequences:** Consider reversibility and limit access to the scope the task needs.
* A system that executes actions needs controls on those actions.

**Speaker Notes:**
Introduce tool authorization, confirmation gates, indirect prompt injection from retrieved web/tool data, and least privilege. Add a careful nuance: text-only chatbots can still cause real harm, so the shift here is the *additional* blast radius of direct side-effecting tool execution.

---

## Slide 31: Minimum sufficient autonomy
### CIS 890 - Lecture 2 — Mishra, Ch. 1, p. 12
* **Task fit:** Identify where adaptive choices improve the outcome.
* **Failure impact:** Consider how errors can affect users, data, and external systems.
* **Control needs:** Choose monitoring and review appropriate to the action scope.
* Autonomy should follow task needs and observed performance.

**Speaker Notes:**
Encourage engineering restraint: extra autonomy widens behavioral variance and control overhead. Ask whether a mostly fixed pipeline with a single bounded adaptive step satisfies the specification more safely and cheaply than a fully open-ended agent.

---

## Slide 32: Production use cases
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 12–14
* **Support and coding:** Diagnose a customer issue or revise code after interpreting failures.
* **Research and data:** Investigate gaps or revise a query after examining intermediate results.
* **Process automation:** Handle exceptions in a business process that spans multiple systems.
* These tasks share decisions that depend on information discovered during work.

**Speaker Notes:**
Summarize the five production domains in the reading (customer support, coding, research/analysis, data analysis, and process automation) by isolating the exact runtime dependency that justifies adaptive control—without repeating unverified market-prevalence percentages.

---

## Slide 33: The coding agent students already use
### CIS 890 - Lecture 2 — Course extension
* **Observed workflow:** Inspect code, propose a change, run tests, and revise after failures.
* **Specification role:** Requirements define the intended behavior and acceptance criteria.
* **Review boundary:** The project defines when changes need human review or approval.
* AI-assisted development and agentic product behavior are separate questions.

**Speaker Notes:**
Tie the theory directly back to VS Code, Claude Code, and OpenSpec: Claude Code behaves as an agent during development while the resulting tic-tac-toe app is deterministic fixed logic. Remind students that passing agent-written tests neither covers every requirement nor authorizes unchecked deployment.

---

## Slide 34: Degrees of human oversight
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 14–15
* **Level 0 — Human-in-the-loop:** Approves each action
* **Level 1 — Human-on-the-loop:** Reviews outputs and can intervene
* **Level 2 — Human-by-exception:** Reviews escalated cases
* **Level 3 — Fully autonomous:** No routine review
* These four levels are the author's practical taxonomy.

**Speaker Notes:**
Teach the exact labels as a practical operational taxonomy (not a formal international standard) and highlight the chapter's conservative ramp-up advice: start at Level 0 or Level 1 and earn higher autonomy through measured reliability.

---

## Slide 35: Evidence for increasing autonomy
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 14–15
* **Reversibility:** Can the system undo an incorrect action?
* **Detection:** Can monitoring identify an error and enable intervention?
* **Performance:** What variance and failure consequences have tests revealed?
* Greater autonomy needs evidence about behavior and consequences.

**Speaker Notes:**
Pair reversibility, error detection, and tested variance with the cost of mistakes—for example, allowing a research agent to save local drafts automatically while requiring human sign-off before external publication. Because the book gives no universal numerical threshold, analysts must specify task-appropriate thresholds.

---

## Slide 36: The five-question decision framework
### CIS 890 - Lecture 2 — Mishra, Ch. 1, p. 15
* **Questions 1–3:** Do later steps depend on intermediate results? Must it choose tools at runtime? Must it revise strategy after observations?
* **Questions 4–5:** Must it maintain progress across steps? Must it assess when the goal is complete?
* The chapter uses the answers as a task-selection heuristic.

**Speaker Notes:**
Present the chapter's scoring heuristic (3+ yes → agent; 1–2 yes → pipeline with adaptive elements; 0 yes → pipeline) while emphasizing it is a heuristic, not a mathematical theorem. Pipelines can also hold state and exit rules; the decisive axis is runtime adaptive control.

---

## Slide 37: Applying the framework to course projects
### CIS 890 - Lecture 2 — Course extension
* **Tic-tac-toe:** Inspect the implemented logic. AI-generated source does not determine its runtime architecture.
* **Workbench:** Parsing and rendering may follow fixed stages. An adaptive review feature could need an agent.
* **Research assistant:** Search gaps and conflicting evidence may require new actions during execution.
* Choose the architecture separately for each feature.

**Speaker Notes:**
Apply the five-question framework across the semester's concrete software artifacts. A flowchart generator (`CodeFlow`) is naturally a deterministic AST-parser-and-renderer pipeline, whereas an adaptive specification reviewer or evidence-gathering research assistant may justify bounded agency on specific sub-features.

---

## Slide 38: The cost of an adaptive run
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 15–16
* **Sources of cost:** Model calls; Tool services; Repeated context; Retries and execution
* **Value delivered:** Compare total run cost with accepted outcomes and the effort the system saves.
* A low price per call can still produce a costly task.

**Speaker Notes:**
Focus on whole-run resource accounting rather than per-token list prices (avoid quoting volatile textbook price tables as live rates). Cost evaluation must compare alternatives that actually meet identical acceptance criteria.

---

## Slide 39: A fixed sequence labeled as an agent
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 16–17
* **Fixed sequence:** Planning, execution, and summary always occur in the same prescribed order.
* **Adaptive sequence:** Observed results can change the next tool, approach, or plan.
* Accurate classification guides reliability work and cost decisions.

**Speaker Notes:**
Introduce the "fake-agent anti-pattern": wrapping a fixed plan→execute→summarize pipeline in agent branding adds complexity without adaptive capability. Reassure students that well-engineered pipelines with validation, retries, and monitoring are often the superior specification choice.

---

## Slide 40: Specification decisions before implementation
### CIS 890 - Lecture 2 — Course extension
* **System requirements** (Complete solution and operating context) → Hosting, service dependencies, and oversight
* **Software requirements** (Allocated software behavior and constraints) → Source interfaces, state, and failure handling
* **Architecture / design** (Implementation structure and mechanisms) → Orchestration components and checkpoint storage
* System choices can impose constraints on software behavior.

**Speaker Notes:**
Reconnect the Chapter 1 agent concepts back to Week 1's System vs. Software vs. Design layering. Clarify that a Software Requirements Specification is already a formal specification, whereas architecture and design documents commit to implementation mechanisms.

---

## Slide 41: Workshop: justify and specify the agent
### CIS 890 - Lecture 2 — 15-minute classroom exercise
* **Choose:** Select a course feature. Explain which decisions need adaptation.
* **Specify:** Write a goal, success evidence, allowed actions, retained state, and an oversight boundary.
* **Challenge:** Inject a poor source, a failed tool, or an exhausted budget. Describe the required response.
* Submission: architecture rationale, five requirements, and acceptance checks.

**Speaker Notes:**
Run this 15-minute exercise (3 min classify, 7 min specify, 5 min peer review) requiring explicit handling of incomplete/exhausted runs. Have peer reviewers challenge each requirement by asking: *"How would we detect a violation?"*

---

## Slide 42: Reading and the next lesson (Chapter 1 Recap)
### CIS 890 - Lecture 2 — Mishra, Ch. 1, pp. 3–18
* **Primary reading:** Nitesh Mishra, *The Agentic Engineer*, Chapter 1: The Mental Model Shift (Supplied pages 3–18)
* **Chapter 2 connection:** Models, tools, memory, behavioral policy, and structured outputs implement the decisions introduced here.
* **Exit discussion:** Which feature needs autonomy, and what evidence justifies the authority you give it?

**Speaker Notes:**
Recap the five takeaways from Chapter 1 (development vs. runtime architecture, justifying adaptation, evidence-based completion, calibrated oversight, whole-run cost) and bridge to Week 3's Chapter 2 building-blocks contract lecture.

---

## Slide 43: OpenSpec assignment Part A
### CIS 890 - Lecture 2
* **Recover:** Document the Week 1 game without changing its source or tests.
* **Review:** Separate observed behavior, intended requirements, and assumptions.
* **Approve:** Commit the reviewed SPEC.md and record acceptance decisions.
* Stop at the review point before building the new version.

**Speaker Notes:**
Walk students through the exact Part A `/opsx:propose` documentation-only reverse-engineering prompt (`OpenSpec` workflow), emphasizing the hard stop for human review before running `apply` or writing any new code. Every claim must cite file/function locations and distinguish observed behavior from intended requirements.

---

## Slide 44: OpenSpec assignment Part B
### CIS 890 - Lecture 2
* **Reconstruct:** Create a new project using only approved SPEC.md and the declared environment.
* **Run:** Build and test the new version without altering the specification.
* **Compare:** Classify behavioral and structural differences with evidence.
* Keep the original baseline and the reconstructed version.

**Speaker Notes:**
Walk through the Part B clean-room reconstruction prompt in an isolated folder and fresh agent session (`Building from SPEC.md.txt`). If the agent hits an ambiguity or contradiction in `SPEC.md`, it must halt and report the defect rather than silently editing or weakening the specification.

---

## Slide 45: The comparison report
### CIS 890 - Lecture 2
* **Behavior:** Apply common action sequences and record actual results.
* **Structure:** Compare files, functions, dependencies, and artifact organization.
* **Interpretation:** Identify permitted variation, omissions, ambiguity, and nonconformance.
* A source diff and a behavioral comparison answer different questions.

**Speaker Notes:**
Require full provenance in the comparison report: prompts, baseline commit IDs, specification revision, environment, and exact test sequences. Keep raw observations cleanly separated from conclusions, and cite the exact `SPEC.md` clause behind every conformance verdict.

---

## Slide 46: Assigned reading RFC 2119
### CIS 890 - Lecture 2
* **Read:** Read the supplied RFC before the next class meeting.
* **Annotate:** Explain MUST, MUST NOT, SHOULD, SHOULD NOT, and MAY.
* **Apply:** Annotate three clauses in your recovered specification.
* Explain the obligation and the evidence needed for each clause.

**Speaker Notes:**
Assign `rfc2119.txt` with a concrete applied exercise: annotate one mandatory clause (`MUST`), one recommendation with a justified exception (`SHOULD`), and one optional capability (`MAY`) from the recovered spec, explaining how flipping `SHOULD` to `MUST` alters verification obligations.

---

## Slide 47: Week 2 submission
### CIS 890 - Lecture 2
* **Controlled artifacts:** Approved SPEC.md, supporting documents, prompts, and commit identifiers.
* **Two implementations:** Original baseline and a fresh reconstruction with run and test results.
* **Engineering review:** Comparison report, unresolved questions, and reasons for specification decisions.
* Submit inspectable evidence rather than an agent's assurance.

**Speaker Notes:**
State the grading posture clearly: honest `FAIL`, `UNKNOWN`, or `NOT CHECKED` labels earn credit for engineering rigor, whereas unverified agent assurances ("everything works!") do not. Remind students to exclude `.venv` and credentials from Git commits.

---

## Slide 48: The next class meeting
### CIS 890 - Lecture 2
* **Review results:** Discuss differences that remain after rebuilding from SPEC.md.
* **Agent building blocks:** Study models, tools, memory, policy, and structured outputs.
* **Flowchart tool:** Specify and build the flowcharter, then inspect tic-tac-toe control flow.
* The game becomes evidence for building the specification toolkit.

**Speaker Notes:**
Close by framing Week 3: students bring their Week 2 comparison reports and RFC 2119 annotations, dive into Chapter 2's five agent building blocks, and specify their first reusable toolkit analyzer (`CodeFlow`) to inspect their tic-tac-toe control flow.

---

## First-Pass Readings (Seed List for Perplexity RLC Open-Access Search)

### Currently Cited in Syllabus / Slides
* **Bradner, S. (1997).** *Key words for use in RFCs to Indicate Requirement Levels* (RFC 2119 / BCP 14), IETF. `[OPEN ACCESS — Primary Standard]`
* **Wiegers, K., & Beatty, J. (2013).** *Software Requirements* (3rd ed.) — Ch. 3 (`30 Nov` map) / Ch. 10–11 (`v7` draft). `[CLOSED / PAID — Reconcile Chapter & Seek Open-Access Equivalent via RLC]`
* **Mishra, N.** *The Agentic Engineer*, Chapter 1: *The Mental Model Shift* (pp. 3–18). `[CLOSED / PAID — Seek Open-Access Equivalent via RLC]`
* **Course Guides:** `OpenSpec.txt`, `Open Claude Code in VSCode.txt`, `Building from SPEC.md.txt`. `[COURSE-PROVIDED]`

### Candidate Open-Access Replacements & Supplements `[VERIFY VIA PERPLEXITY RLC]`
* **IETF RFC 8174 (Leiba, 2017):** *Ambiguity of Uppercase vs Lowercase in RFC 2119 Key Words* — essential open-access update clarifying uppercase normative keyword semantics.
* **Wooldridge, M., & Jennings, N. R. (1995):** *Intelligent Agents: Theory and Practice* (*Knowledge Engineering Review*) — foundational open-access/preprint reference for classical autonomy, reactivity, and proactiveness.
* **Yao, S., et al. (2023):** *ReAct: Synergizing Reasoning and Acting in Language Models* (ICLR 2023 / arXiv) — primary open-access paper cited in Chapter 1's lineage.
* **Anthropic Engineering Blog (2024):** *Building Effective Agents* — widely cited open-access taxonomy distinguishing fixed workflows/pipelines from autonomous agent loops.
* **OWASP Top 10 for Large Language Model Applications (Indirect Prompt Injection & Excessive Agency):** Open-access security reference grounding Slide 30's trust-boundary discussion.
