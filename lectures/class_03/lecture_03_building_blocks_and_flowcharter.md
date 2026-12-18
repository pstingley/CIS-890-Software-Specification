# CIS 890: Software Specification in the Age of Agentic AI

| Phase | Module | Lecture | Date |
| :--- | :--- | :--- | :--- |
| **Phase 1:** Foundations Through Experience | **Module 3:** Agent Building Blocks, Setup Evidence & `CodeFlow` | **Lecture 3:** Agent Building Blocks, Setup Evidence, `CodeFlow`, and Historical `CRS C-3` Review | Week 3 (TBD) |

> **Grounding Note:** Integrates all 65 slides of `Week_3_Agent_Setup_and_Specification_Toolkit_10_12_2026.pptx` verbatim (Slides 5–36 correspond 1-to-1 with `Agentic_System_Specification_Building_Blocks.pptx`, Slides 1–32). Because 65 slides exceed a single 75–90 minute lecture, teach Slides 1–10, 50–65 live and select targeted slides from the Chapter 2 contract block (Slides 11–36) and setup walkthrough (Slides 37–49), assigning the rest as reference notes. *(Cross-reference: `Flowcharter by Spec.docx` provides a full worked case study of the `CodeFlow` specification-repair cycle for Week 4 debrief.)*

---

## Slide 1: Agent building blocks and the flowchart tool
### CIS 890 - Lecture 3
* Specification evidence and reusable analysis tools
* Week 3 — Patrick Stingley

**Speaker Notes:**
Re-anchor the room: software specification remains the primary subject, while agent building blocks are enabling content. Today bridges Week 2's clean-room rebuild to commissioning our first reusable analysis tool (`CodeFlow`) from specification and examining the historical `CRS C-3` specification.

---

## Slide 2: Week 3 learning outcomes
### CIS 890 - Lecture 3
* **Explain:** Relate agent building blocks and setup evidence to software requirements.
* **Specify:** Define a bounded flowchart tool before the coding agent implements it.
* **Evaluate:** Inspect tic-tac-toe control flow and review a historical specification.
* The tools support engineering judgments about specifications.

**Speaker Notes:**
Clarify scope boundaries up front: the required toolkit increment is the bounded Python flowcharter (`CodeFlow`), while full PostgreSQL/pgvector and Langfuse deployment is demonstrated as an extension consistent with the syllabus.

---

## Slide 3: Debrief the rebuild from SPEC.md
### CIS 890 - Lecture 3
* **Behavior:** Compare original and reconstructed games using common actions.
* **Structure:** Inspect changes in files, functions, dependencies, and interfaces.
* **Intent:** Distinguish allowed variation, unresolved requirements, and violations.
* Use the approved specification to interpret the evidence.

**Speaker Notes:**
Have one or two students walk through a specific `SPEC.md` clause, its behavioral check, and a difference between Week 1 and Week 2 implementations. Reinforce that rebuilding from specification never guarantees identical source code—it tests behavioral conformance and exposes residual ambiguity.

---

## Slide 4: Today's demonstration sequence
### CIS 890 - Lecture 3
* **Building blocks:** Connect models, tools, memory, policy, and output contracts to requirements.
* **Runnable evidence:** Walk through the supplied setup guides and inspect actual outcomes.
* **Toolkit increment:** Commission a flowchart tool through the reviewed OpenSpec workflow.
* The lecture and setup demonstrations feed the specification exercise.

**Speaker Notes:**
Outline the three-part session structure and let students know the full 32-slide Chapter 2 reference deck is embedded cleanly (Slides 5–36) alongside setup guides (Slides 37–49) and the `CodeFlow` / `CRS C-3` homework specifications (Slides 50–65).

---

## Slide 5: Specifying an agentic system (Mishra, Ch. 2, pp. 19–44)
### CIS 890 - Lecture 3 — From five building blocks to requirements we can verify
* Models • Tools • Memory • Policy • Structured outputs
* Graduate lesson | Instructor notes included

**Speaker Notes:**
Introduce Chapter 2's five architectural building blocks and frame the pacing (models, tools, memory/policy, structured outputs/scaffold, exercise). Note that all book concepts are paraphrased and CIS 890 contract/verification extensions are explicitly labeled.

---

## Slide 6: What students will be able to do (Building Blocks)
### CIS 890 - Lecture 3 — Course extension
* **Explain:** Distinguish a model, an agent, and the surrounding system.
* **Specify:** Define interfaces, authority, memory, budgets, and completion.
* **Verify:** Turn a failure mode into a requirement and an acceptance test.
* Deliverable: a one-page specification for a research assistant.

**Speaker Notes:**
Open with the trust question: *"If an AI returns a good answer once, what else must be true before we can trust the system?"* Elicit permissions, evidence, reliability, cost, and reproducibility before mapping them onto contracts.

---

## Slide 7: An agent chooses the next step
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 19–20, 24–26
* **Goal:** A task to pursue and evidence that would establish completion.
* **Decision:** Use current state and observations to choose an allowed next action.
* **Feedback:** Observe the action's result and revise the next decision.
* An agent pursues a goal through a feedback loop of decisions and actions.

**Speaker Notes:**
Present this operational definition as a teaching synthesis for LLM agents (acknowledging non-LLM agents exist), stressing that autonomy is always bounded by delegated authority, allowed actions, and explicit stopping rules.

---

## Slide 8: The Difference is who determines the next step
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 19, 24–26
* **Chatbot:** Responds to a user turn | Spec focus: Answer quality, context, permitted tools
* **Fixed workflow:** Developer defines the sequence | Spec focus: Stages, branches, inputs, outputs
* **Agentic workflow:** Model selects steps within runtime rules | Spec focus: Decision policy, action limits, exits

**Speaker Notes:**
Clarify that these structures compose rather than sitting in mutually exclusive silos—a fixed workflow can contain one agentic node, and a chatbot UI can wrap an agent. Point out that even in the third row, the runtime still enforces hard rules.

---

## Slide 9: The loop has an execution boundary
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 24–26
* 1 Model decision → 2 Check request → 3 Execute tool → 4 Observe / update
* **Harness:** Budgets, Exit checks, Trace, Failure handling
* Model proposal ≠ permission ≠ execution ≠ verified success

**Speaker Notes:**
Trace one action across the execution boundary: the model proposes a call, runtime validates schema and authority, the tool executes (or returns a rejection observation), and the harness—not the model alone—evaluates completion and budget exits.

---

## Slide 10: The five building blocks become contracts
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 19, 43
* **Model:** Next-step decisions | Specify: Capability and evaluation criteria
* **Tools:** Access and action | Specify: Input/output contracts and authority
* **Memory:** Context and retained knowledge | Specify: Retention, retrieval, isolation
* **System prompt:** Behavioral policy | Specify: Role, strategy, constraints, success
* **Structured outputs:** Machine-readable decisions | Specify: Schema, validation, fallback

**Speaker Notes:**
Use this five-row table as the structural map for Slides 11–31, asking at each row which obligations can be guided by prompts versus which must be enforced deterministically in code by the surrounding harness.

---

## Slide 11: Specify the whole system boundary
### CIS 890 - Lecture 3 — Course extension
* **Platform:** Host hardware, operating system, runtime, network, and deployment.
* **Dependencies:** Model service, search service, data stores, credentials, and tool providers.
* **Operations:** Monitoring, updates, recovery, ownership, and recurring cost.
* The specification must include the services on which the agent depends.

**Speaker Notes:**
Draw the system boundary explicitly around external dependencies: an upstream search API outage is external, but timeout thresholds, error envelopes, and fallback behavior are internal software obligations.

---

## Slide 12: Model choice is a per-task decision
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 20–23
* **Capability:** Can it choose tools, follow constraints, and recover from failures?
* **Cost:** Measure the entire run: all model calls, tool calls, and retries.
* **Latency:** Measure user-visible completion time across the whole trajectory.
* Treat the context window as a finite resource budget.

**Speaker Notes:**
Treat small/mid/frontier model tiers as qualitative heuristics rather than guarantees. Note the analytical catch in per-call price comparisons: trajectory cost depends on total iterations, retries, and growing context—not just unit price.

---

## Slide 13: A cheap call can produce an expensive run
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 20–22
* **Option A:** $0.005 per call × 12 calls to finish → Run cost: $0.060 (Assumed task meets acceptance criteria)
* **Option B:** $0.020 per call × 2 calls to finish → Run cost: $0.040 (Assumed task meets acceptance criteria)
* Run cost = sum of model-call costs + tool costs
* Select by accepted outcomes and total resources consumed.

**Speaker Notes:**
Walk through the illustrative arithmetic ($0.005 × 12 = $0.060 vs. $0.020 × 2 = $0.040, excluding tool charges) to prove that cheaper per-call models can cost more when they thrash or retry. Stress that this does not mean frontier models always win—measure representative tasks empirically.

---

## Slide 14: Choose models with evidence
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 21–23
* **Requirement:** The system shall expose the model configuration without changing decision code.
* **Evaluation:** Measure tool choice, recovery, task success, cost, and latency on representative tasks.
* **Selection:** Choose the least costly configuration that meets the declared thresholds.
* Low temperature can reduce variation; it does not guarantee repeatability.

**Speaker Notes:**
Decouple requirements from vendor brand names by making model configuration externalized and testable. Remind students that some reasoning models do not expose temperature, and low temperature neither proves correctness nor guarantees bitwise determinism.

---

## Slide 15: Tools connect decisions to operations
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 24–27
* **Description:** Names the operation, its intended use, and its parameters.
* **Request:** Model emits a tool name, arguments, and a call identifier.
* **Execution:** Runtime resolves the request, runs the function, and returns a matched result.
* Saying "I searched" is not evidence that a search occurred.

**Speaker Notes:**
Highlight the call identifier correlating each model request to its runtime result, and explain that delegating arithmetic to a calculator tool is about verifiability and repeatability rather than assuming models always fail arithmetic.

---

## Slide 16: A tool needs more than a function name
### CIS 890 - Lecture 3 — Course extension (`search_sources` contract)
* **Inputs:** `query: text; limit: integer 1–10` | Acceptance: Reject empty query and limit 11
* **Outputs:** `status, results, source IDs, retrieval time` | Acceptance: Validate response schema
* **Authority:** `Approved public sources; read-only` | Acceptance: Reject access beyond allowed scope
* **Failure:** `Typed timeout or rate-limit result` | Acceptance: Return recoverable error observation
* **Budget:** `Per-call deadline and charged cost` | Acceptance: Deadline enforced; usage recorded

**Speaker Notes:**
Show how a full tool contract specifies validation, response shape, least-privilege authority, typed failures, and deadlines—not just a Python function signature. Note practical edge cases like partial result counts, URL allowlists, and redirect handling.

---

## Slide 17: Errors must become usable observations
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 26–27, 38–39
* **Opaque failure:** `None` — The next decision has no useful evidence about what went wrong.
* **Explicit failure:** `status: error`, `code: rate_limited`, `retry_after: 15 seconds`
* **Recovery policy:** Retry within the remaining budget, choose a fallback, or report partial completion.
* Recovery requires both an informative result and a bounded policy.

**Speaker Notes:**
Ask whether every error should be retried—answer: no. Distinguish invalid arguments and forbidden actions (do not retry) from transient rate limits (bounded retry), and flag idempotency requirements whenever tools mutate external state.

---

## Slide 18: From tool failures to requirements
### CIS 890 - Lecture 3 — Course extension (pp. 26–27)
* **Invented tool** → Only registered tools shall execute. | Test: Request `unknown_tool`; no execution
* **Invalid arguments** → Arguments shall pass validation first. | Test: Supply wrong type; return typed error
* **Prose instead of action** → Action claims shall reference a recorded result. | Test: Claim search without result; flag claim
* **One of three calls fails** → Each call shall have an individual outcome. | Test: Inject one timeout; retain two successes

**Speaker Notes:**
Demonstrate turning concrete failure modes into traceable requirements (`T-01`–`T-04`) and deterministic acceptance tests. Note that enforcing "action claims reference recorded results" requires an explicit validator, not just a polite sentence in the system prompt.

---

## Slide 19: Memory has different scopes
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 27–30
* **Working context:** Goal, retrieved passages, current results | Question: What fits in this model call?
* **Persistent knowledge:** Saved papers and verified notes | Question: What survives, and how is it retrieved?
* **Episodic records:** Prior searches and their outcomes | Question: What experience can inform the next run?

**Speaker Notes:**
Clarify that episodic memory is a subtype of persistent memory, and separate storage medium (relational, graph, vector store) from memory semantics. Data on disk has zero effect on the model until an explicit retrieval policy loads it into working context.

---

## Slide 20: Retrieval and write-back need policies
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 28–30
* Working context: goal + relevant evidence + current observations
* Persistent store: facts, documents, relationships, and past episodes
* `↑ Retrieve a relevant slice` | `↓ Validate and retain`

**Speaker Notes:**
Trace both arrows of the memory boundary: retrieval must filter by user, project, relevance, provenance, freshness, and token budget, while write-back must validate what is trustworthy enough to persist.

---

## Slide 21: Memory is part of the system specification
### CIS 890 - Lecture 3 — Course extension
* **Retention:** Define what to keep, for how long, and how corrections or deletion propagate.
* **Isolation:** Scope retrieval and writes to the authorized user and project.
* **Evidence:** Record source, retrieval time, version, and whether a note is fact or inference.
* A stored model answer is not automatically verified knowledge.

**Speaker Notes:**
Walk through testable memory requirements (`M-01` cross-project isolation; `M-02` superseding corrected notes) and note that caches, vector indexes, and episodic logs must also honor deletion and invalidation rules.

---

## Slide 22: The system prompt specifies behavior
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 30–32
* **Role and objective:** What the agent serves and the outcome it pursues.
* **Tool strategy:** When to use tools and how to choose among them.
* **Limits and success:** Limits, uncertainty handling, output expectations, and success criteria.
* Organize the policy into labeled sections that can be reviewed and tested.

**Speaker Notes:**
Explain that grouping the book's five prompt sections into structured, versioned blocks makes behavioral policy inspectable—while reiterating that prompts steer behavior rather than cryptographically enforcing security or budget limits.

---

## Slide 23: Put each concern where it can be enforced
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 32–33
* **Tool use guidance** → Tool description and prompt strategy | Verification: Tool-selection evaluations
* **Output shape** → Schema and boundary validator | Verification: Malformed-output tests
* **Access restriction** → Runtime authorization and credentials | Verification: Denied-request tests
* **Run budget** → Harness configuration and accounting | Verification: Budget-exhaustion tests
* **Role and mission** → Versioned system prompt | Verification: Task and policy evaluations

**Speaker Notes:**
Use this matrix to cure the "append another line to the prompt" anti-pattern. A schema checks shape (not truth or permission), and preventing edits to source files belongs in runtime file/API permissions first, with prompt guidance second.

---

## Slide 24: Output format and task success are distinct
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 31–32, 41–44
* **Format:** Return a comparison table, source references, and unresolved questions.
* **Success:** Each compared claim has supporting evidence or an explicit uncertainty label.
* **Exit:** Declare complete, partial, failed, or cancelled with a recorded reason.
* "The model returned an answer" is only a candidate completion signal.

**Speaker Notes:**
Separate syntactic format compliance from substantive evidence support, and avoid defining success by arbitrary source counts. Point out that an unavailable source legitimately yields a `partial` status rather than silent omission or a crash.

---

## Slide 25: Structured outputs stabilize interfaces
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 33–35
* **Free-text decision:** "Probably billing, though perhaps sales." — Which branch does the code take?
* **Constrained decision:** `category: billing` (Allowed: `billing`, `technical`, `sales`)
* **Validation:** Reject a missing field, wrong type, or value outside the allowed set.
* Structural validity is necessary; factual correctness needs separate checks.

**Speaker Notes:**
Show how constrained schemas eliminate brittle string parsing at software boundaries while warning that valid JSON cannot prove a classification is right—nor does a `[0, 1]` confidence number prove probability calibration.

---

## Slide 26: An answer needs an evidence contract
### CIS 890 - Lecture 3 — Course extension
* JSON example: `{"status": "partial", "claims": [{"text": "Illustrative claim", "source_ids": ["S2"]}], "unresolved": ["Source unavailable"]}`
* Validate the fields and allowed values.
* Check that `S2` exists.
* Check whether `S2` supports the claim.
* Report unresolved evidence.

**Speaker Notes:**
Distinguish three escalating verification layers on this research-assistant JSON contract: schema validity (fields/enums), referential integrity (`S2` exists in the source registry), and semantic entailment (`S2` actually supports the claim). The harness—not just the model—must govern `status`.

---

## Slide 27: Handle invalid outputs at the boundary
### CIS 890 - Lecture 3 — Mishra, Ch. 2, p. 35
* **1 Validate:** Check the schema before downstream code consumes the response.
* **2 Repair:** Return a specific validation error; allow a bounded correction attempt.
* **3 Fall back:** When attempts or budgets are exhausted, return an explicit outcome.
* Invalid output must not silently become a routing decision.

**Speaker Notes:**
Trace the validate→repair→fallback loop: repair prompts name the exact missing/invalid field, consume the same overall budget, and never endlessly retry refused or unauthorized requests.

---

## Slide 28: A runnable scaffold exposes the seams
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 36–42
* `state.py` — Goal, messages, iterations, final answer | Future: Budget and exit evidence
* `tools.py` — Named tool registry; calculator | Future: Scoped suite and error contracts
* `prompt.py` — Composed behavior policy | Future: Deployment-specific policy
* `graph.py` — Configured decision/action graph | Future: Harness-managed execution
* `run.py` + dependencies — Entry point and environment | Future: Repeatable deployment

**Speaker Notes:**
Show how `build_graph(config)` cleanly separates state, tools, policy, graph wiring, and entry point so Week 4's harness can wrap the same structure without rewriting it. Note that Python `TypedDict` documents state shapes without enforcing every runtime invariant by itself.

---

## Slide 29: Trace a tiny agent from request to result
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 39–42
* **User goal:** 17% of 4,200, then add 90
* **Request C1:** `calculator: 4200 * 0.17` → **Observation C1:** `success; value 714`
* **Request C2:** `calculator: 714 + 90` → **Observation C2:** `success; value 804`
* Acceptance: result 804, valid arithmetic calls, recorded outcomes.

**Speaker Notes:**
Walk through the two-step arithmetic trace ($4200 \times 0.17 = 714$, $714 + 90 = 804$) while pointing out that a one-call expression (`4200 * 0.17 + 90`) is also a valid trajectory. Acceptance tests should verify the required outcome and policy compliance rather than over-specifying one rigid internal step sequence.

---

## Slide 30: Good components still need a harness
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 41–44
* **Limits:** Step count, tokens, cost, tool deadlines, and overall time.
* **Progress:** Detect repeated actions, stalled runs, and oscillation.
* **Honest exits:** Separate verified success from partial work, failure, and cancellation.
* The scaffold's soft stop is deliberately incomplete.

**Speaker Notes:**
Bridge to Chapter 3 (Week 4): even cleanly specified components fail safely only when wrapped in an external harness enforcing hard resource caps, loop/stall detection, and cancellation accounting.

---

## Slide 31: Specify behavior when the budget runs out
### CIS 890 - Lecture 3 — Course extension
* **Requirement H-01:** Before dispatch, the runtime shall check the remaining allowed resources.
* **Failure behavior:** If a hard limit is reached, stop new calls and return partial work with the exit reason.
* **Acceptance test:** Force the step limit after a successful fetch; preserve evidence and mark the run partial.
* Define resource units, accounting rules, and what happens at each limit.

**Speaker Notes:**
Discuss concrete edge cases for `H-01`: zero initial budget, exact-boundary usage, token overshoot, concurrent dispatches, and preserving already-gathered evidence when halting.

---

## Slide 32: Running project: a student research assistant
### CIS 890 - Lecture 3 — Course extension
* **Mission:** Investigate a question and produce an evidence-linked comparison.
* **Actions:** Search, fetch approved sources, calculate, and save a draft in a scoped workspace.
* **Constraints:** Preserve provenance, honor budgets, and identify conflicting or missing evidence.
* The agent may adapt its search; the runtime enforces its authority.

**Speaker Notes:**
Use the bounded student research assistant to make every building-block contract concrete. Emphasize starting with a single agent benchmarked against a fixed search-and-summarize pipeline before adding orchestration complexity.

---

## Slide 33: Trace every requirement to evidence
### CIS 890 - Lecture 3 — Course extension
* **R-01: only allowed fetches** → Fetch tool + destination checks | Evidence: Forbidden destination rejected
* **R-02: claims reference sources** → Output schema + evidence checks | Evidence: Missing and false references flagged
* **R-03: bounded execution** → Harness + usage accounting | Evidence: Forced limit produces partial result
* **R-04: project-scoped memory** → Retrieval/write authorization | Evidence: Cross-project record excluded
* **R-05: usable tool errors** → Tool adapter + result schema | Evidence: Injected timeout becomes observation

**Speaker Notes:**
Model a compact requirement-to-enforcement-to-evidence traceability matrix. Remind students that some obligations (`R-01`, `R-03`, `R-04`, `R-05`) admit deterministic tests while semantic obligations (`R-02` claim support) require reviewed evaluation sets alongside schema checks.

---

## Slide 34: Workshop: write the one-page specification
### CIS 890 - Lecture 3 — 15-minute classroom exercise
* **Teams specify:** Goal and success evidence; System boundary and tools; Memory and output contracts
* **Inject a failure:** Source times out; Model invents a citation; Budget ends during research
* **Teams submit:** Five shall requirements; An enforcement location for each; One acceptance test per requirement
* Reviewer challenge: how would you know the requirement failed?

**Speaker Notes:**
Time-box this exercise (2 min briefing, 8 min drafting, 5 min cross-review). Reject vague adjectives like "reliable" or "secure"; require every `SHALL` clause to pair an observable trigger, enforcement layer, and failure-detection test.

---

## Slide 35: Debrief: test the specification
### CIS 890 - Lecture 3 — Assessment rubric
* **Architecture:** Can students explain who proposes, who authorizes, and who executes?
* **Contracts:** Are inputs, outputs, errors, and retained state explicit?
* **Verification:** Do tests cover successful outcomes, invalid outputs, and exhausted budgets?
* Exit question: where does "the agent says done" become verified completion?

**Speaker Notes:**
Debrief using the 20-point rubric (4 pts each across boundary/authority, contracts, success/exit criteria, traceability, and failure/budget behavior). Look for exit answers that place completion verification in independent runtime/harness checks.

---

## Slide 36: Reading and the next lesson (Chapter 2 Recap)
### CIS 890 - Lecture 3 — Mishra, Ch. 2, pp. 19–44
* **Primary reading:** Nitesh Mishra, *The Agentic Engineer*, Chapter 2: The Building Blocks (Supplied pages 19–44)
* **Companion code:** `github.com/knitesh/the-agentic-engineer-code` (Chapter milestone: `ch02-scaffold`)
* **Next lesson:** Harness and loop engineering; Independent exit checks; Budget enforcement; Progress and recovery

**Speaker Notes:**
Close the Chapter 2 block by linking directly to the companion scaffold milestone (`ch02-scaffold`) and previewing Chapter 3's harness/ReAct engineering in Week 4.

---

## Slide 37: Agent setup in two stages
### CIS 890 - Lecture 3
* **Initial run:** Use the companion repository and local project environment.
* **Persistent state:** Add PostgreSQL and pgvector when persistence is needed.
* **Observability:** Add Langfuse to inspect the agent's recorded execution.
* A working initial run precedes the service extensions.

**Speaker Notes:**
Frame the two-stage setup walkthrough (`Agentic_setup` Parts 1–2): prove the minimal in-memory run works first before layering Dockerized PostgreSQL/pgvector and Langfuse tracing as an extension.

---

## Slide 38: Repository and Python environment
### CIS 890 - Lecture 3
* **Obtain:** Open the companion code in its own project folder.
* **Isolate:** Create `.venv` and install the repository requirements there.
* **Record:** Record the repository revision and dependency versions.
* Use the project interpreter for installation and execution.

**Speaker Notes:**
Walk through cloning `the-agentic-engineer-code`, creating `.venv`, and installing `requirements.txt` with the project interpreter—recording exact commit SHA and package versions rather than silently drifting across releases.

---

## Slide 39: Configuration and credentials
### CIS 890 - Lecture 3
* **Local settings:** Create `.env` from the example once, then edit it.
* **Model access:** Set the required model-service credential in your own environment.
* **Version control:** Keep `.env` and credentials out of repository commits.
* An editor subscription and a configured model API serve different roles.

**Speaker Notes:**
Clarify a frequent student confusion: a Claude Pro / editor subscription is separate from a runtime model API key (`OPENAI_API_KEY` in `.env`). Copy `.env.example` once, never print secrets in terminal screenshots, and honor published course spending limits.

---

## Slide 40: The initial agent run
### CIS 890 - Lecture 3
* **Launch:** Load the saved environment before launching `agent.run`.
* **Observe:** Inspect tool requests, results, status, and iteration count.
* **Judge:** Compare the actual output with the requested task.
* Expected arithmetic result: 17% of 4,200 plus 90 equals 804.

**Speaker Notes:**
Launch `agent.run` with `load_dotenv('.env', override=True)` via the `.venv` interpreter and inspect the live trace. Emphasize that the instructor's recorded 3-iteration run is historical evidence, not a hardcoded iteration target.

---

## Slide 41: Configuration and authentication diagnostics
### CIS 890 - Lecture 3
* **Saved value:** Confirm that the expected setting exists in `.env` without displaying it.
* **Effective value:** Load `.env` with the intended precedence over inherited variables.
* **Service response:** Record whether the service accepts the credential.
* A stored key and an authenticated request are different checks.

**Speaker Notes:**
Share the real diagnostic lesson from setup: a `401` error caused by an inherited shell variable shadowing `.env` until `override=True` was applied. Teach students to separate file presence, effective runtime value, and upstream authentication.

---

## Slide 42: Completion versus clarification
### CIS 890 - Lecture 3
* **Arithmetic task:** The recorded first run returned the expected value 804.
* **Follow-up task:** The recorded second run asked what value to multiply.
* **Specification:** Define completion and clarification as distinct outcomes.
* A `goal_achieved` label must be checked against task evidence.

**Speaker Notes:**
Highlight a sharp empirical defect from the setup trace: the agent emitted `goal_achieved` even though its text actually asked the user for missing information. Ask students to draft a requirement and check that rejects a clarification prompt labeled as completed work.

---

## Slide 43: Persistent storage and service boundaries
### CIS 890 - Lecture 3
* **Agent database:** Store execution checkpoints in the agent's PostgreSQL database.
* **Semantic records:** Use `pgvector` for the configured semantic-memory feature.
* **Trace service:** Keep Langfuse's own service data separate.
* Checkpoint persistence does not prove semantic recall.

**Speaker Notes:**
Explain the service isolation boundaries (agent DB on `localhost:5433`, Langfuse DB on `5432`) and distinguish execution checkpointing from verified semantic storage/recall.

---

## Slide 44: PostgreSQL setup and readiness
### CIS 890 - Lecture 3
* **Start:** Create or start the local agent database container.
* **Initialize:** Apply the repository migration with stop-on-error behavior.
* **Check:** Verify database readiness, extension, and connection.
* Use the guide's database settings consistently across services.

**Speaker Notes:**
Walk through Docker readiness, `pg_isready`, and applying `migrations/001_memory.sql` with `psql -v ON_ERROR_STOP=1` without clobbering existing containers or volumes.

---

## Slide 45: The documented memory code corrections
### CIS 890 - Lecture 3
* **Connection:** Use the connection settings required by checkpoint initialization.
* **Embedding type:** Adapt embeddings to the vector type expected by the installed packages.
* **Result shape:** Match cursor row format to the recall code.
* Use the complete replacements in the matching setup guide.

**Speaker Notes:**
Point out why version pinning matters (`autocommit=True`, `dict_row`, `register_vector`, NumPy embedding arrays): inspect the baseline files before applying historical patches, and verify checkpointing separately from remember/recall behavior.

---

## Slide 46: Startup delays and reproducibility
### CIS 890 - Lecture 3
* **Measure:** Time the certificate-loading step separately from a model request.
* **Localize:** Compare the same certificate bundle in a local path.
* **Retest:** Preserve certificate verification and record the result.
* A slow step identifies a symptom before it establishes a cause.

**Speaker Notes:**
Use the 13.97-second Google Drive certificate-load measurement to model disciplined systems debugging: isolate the slow step, test a local `SSL_CERT_FILE` copy without disabling TLS verification, and avoid over-generalizing one machine's observation.

---

## Slide 47: Langfuse service setup
### CIS 890 - Lecture 3
* **Separate folder:** Place the Langfuse service checkout outside the agent project.
* **Service configuration:** Create its service settings once and start Docker Compose.
* **Local project:** Create the tracing project and configure the agent's trace keys.
* The service stack and the agent each use their own `.env`.

**Speaker Notes:**
Emphasize separating the Langfuse Compose checkout (and its `.env` secrets) from the agent repository, noting the Windows `core.longpaths` fix and keeping all locally generated API keys private.

---

## Slide 48: Trace and memory acceptance evidence
### CIS 890 - Lecture 3
* **Connection evidence:** Check database access and stored execution checkpoints.
* **Recorded traces:** Confirm trace authentication and visible agent-run records.
* **Behavioral checks:** Test whether a fact is retained and recalled as specified.
* Each check supports a different claim about the system.

**Speaker Notes:**
Teach students to read observability dashboards skeptically: a `$0.00 / No data` panel does not prove zero cost, and seeing 24 database rows does not prove user isolation or accurate semantic recall.

---

## Slide 49: Routine operation and recovery
### CIS 890 - Lecture 3
* **Start:** Start the agent database and the separate tracing stack.
* **Stop:** Stop services while retaining their data volumes.
* **Reproduce:** Rerun from a recorded environment and inspect the outcomes.
* Operations and recovery belong in the specification record.

**Speaker Notes:**
Distinguish `docker stop` (preserving persistent volumes) from container/volume destruction, and require students to document ports and startup dependencies so a peer can reproduce the run.

---

## Slide 50: Building from the approved SPEC.md
### CIS 890 - Lecture 3
* **Prepare:** Create an isolated folder containing the reviewed specification.
* **Constrain:** Give the agent the declared environment and a fixed scope.
* **Verify:** Run the application and check the specified behavior.
* Preserve the specification and record unresolved questions.

**Speaker Notes:**
Reinforce clean-room specification execution (`Building from SPEC.md.txt`): prompt instructions declare the scope boundary, while folder isolation and tool permissions actually enforce it.

---

## Slide 51: Reconstruction evidence and controlled changes
### CIS 890 - Lecture 3
* **Baseline:** Save the specification version and the reconstruction commit.
* **Results:** Keep run commands, actual outputs, and test results.
* **Review:** Resolve disagreements through an explicit requirement decision.
* Passing tests do not authorize silent specification changes.

**Speaker Notes:**
Tie versioned baselines, `.gitignore` hygiene, and explicit change control directly into the Week 3 toolkit commission: agents may never quietly weaken `SPEC.md` just to make tests go green.

---

## Slide 52: The flowchart tool charter
### CIS 890 - Lecture 3
* **Purpose:** Expose the supported control flow of Python source.
* **Initial scope:** Analyze the tic-tac-toe functions and their branches, loops, and exits.
* **Future role:** Become the first reusable component of the specification toolkit.
* Approve the tool's obligations before implementation.

**Speaker Notes:**
Launch the `CodeFlow` toolkit commission. Keep the Phase 1 Python subset intentionally bounded (leaving multi-language analyzers as an architectural seam), and stress that a control-flow diagram aids inspection without proving program correctness.

---

## Slide 53: Input output and failure contracts
### CIS 890 - Lecture 3
* **Input:** A declared Python file or supported function in the approved workspace.
* **Output:** A readable flowchart with source locations and labeled control flow.
* **Failure:** A clear diagnostic for parse errors or unsupported constructs.
* The tool must disclose what it could not analyze.

**Speaker Notes:**
Require static analysis without executing or modifying target files, traceable file/function/line references, browsable HTML + SVG + deterministic JSON graph output, and explicit partial/unsupported diagnostics.

---

## Slide 54: Control flow and the syntax tree
### CIS 890 - Lecture 3
* **Parse:** Read the Python Abstract Syntax Tree (AST).
* **Model:** Represent supported decisions, loops, returns, and exits as a graph.
* **Render:** Lay out the graph and link labels to the original source.
* State the semantics of the supported subset.

**Speaker Notes:**
Distinguish syntax (AST) from control-flow transfer semantics (CFG). Emphasize documenting unsupported Python features—dynamic dispatch, complex exceptions, `async`, comprehensions/generators—rather than inventing misleading edges.

---

## Slide 55: Reference cases for the flowchart tool
### CIS 890 - Lecture 3
* **Decision** → Both outcomes with distinct edge labels | Fixture: An `if/else` fixture contains both paths
* **Loop** → Entry, repeated path, and termination path | Fixture: A `while` fixture shows the back edge and exit
* **Return or exit** → A terminal path with source reference | Fixture: A `return` fixture has no normal continuation

**Speaker Notes:**
Define the minimum independent reference fixtures (`if/else`, `while`/`for`, `return`, sequential statements, parse errors). Highlight the semantic distinction between a function `return`, an escaping exception, and whole-process termination (foreshadowing the `CodeFlow` bugs documented in `Flowcharter by Spec.docx`).

---

## Slide 56: Readable rendering as a requirement
### CIS 890 - Lecture 3
* **Fit:** Keep all supported labels and nodes inside the visible report.
* **Separation:** Prevent overlapping nodes and ambiguous edge routes.
* **Navigation:** Identify functions and source locations for inspection.
* Validate the layout using actual report examples.

**Speaker Notes:**
Make visual legibility a testable specification requirement: no clipped viewBox boxes, no overlapping wrapped labels, and top-to-bottom entry-to-exit flow. Remind students that screenshots verify layout only—not CFG semantic accuracy—and that passing unit tests can still miss clipped or overlapping SVGs.

---

## Slide 57: OpenSpec proposal and implementation
### CIS 890 - Lecture 3
* **Propose:** Define supported syntax, graph behavior, report output, and exclusions.
* **Review:** Inspect the specification, design, tasks, and acceptance cases.
* **Apply:** Implement the approved increment and report evidence.
* The proposal review precedes the implementation step.

**Speaker Notes:**
Walk through the `/opsx:propose` prompt for `CodeFlow`, insisting on a hard review stop before running `apply`. Point out that reviewing control-flow arrows (`break` vs. `continue`, short-circuit labels, bare `raise`, `finally`) *before* coding prevents the agent from implementing spec bugs cleanly.

---

## Slide 58: Inspection of the tic-tac-toe code
### CIS 890 - Lecture 3
* **Game logic:** Inspect win, draw, turn, and board-update branches.
* **Input paths:** Trace invalid input and occupied-square handling.
* **Exit meaning:** Separate function returns from game exit and replay behavior.
* Compare each chart with the source and observed behavior.

**Speaker Notes:**
Run `CodeFlow` on both Week 1 and Week 2 tic-tac-toe baselines and perform line-by-line checks on at least two functions (e.g., `validate_move`, `check_win`, `play_game`). Forbid editing tic-tac-toe to hide flowcharter bugs—log them as tool defects or limitations.

---

## Slide 59: Tool quality and its limits
### CIS 890 - Lecture 3
* **Reference cases:** Use small fixtures with known expected paths.
* **Regression:** Recheck them when parsing or rendering changes.
* **Interpretation:** Explain what the chart supports and what remains uncertain.
* A polished diagram still needs semantic validation.

**Speaker Notes:**
Warn against circular testing: if the same agent generates both a flawed analyzer and matching tests, "18/18 tests passed" proves nothing. Students must verify expected CFG edges independently against Python semantics.

---

## Slide 60: Homework 1 Flowchart toolkit increment
### CIS 890 - Lecture 3
* **Specification:** Submit the reviewed tool SPEC.md and supported-syntax contract.
* **Implementation:** Build the tool using OpenSpec and apply it to tic-tac-toe.
* **Evidence:** Provide fixture results, two inspected functions, and limitations.
* Preserve source inputs and both game baselines.

**Speaker Notes:**
Review the required HW 1 commit package: OpenSpec artifacts, source, independent fixtures (valid/invalid, branch, loop, return, unsupported), sample reports, commit IDs, verification report, and an explanation of at least one rejected or revised agent proposal.

---

## Slide 61: Homework 2 Setup evidence
### CIS 890 - Lecture 3
* **Initial run:** Demonstrate the configured initial agent or report the exact blocker.
* **Specification note:** Write one requirement prompted by a setup or completion problem.
* **Service extension:** Use the Part 2 guide for the demonstrated storage and tracing extension.
* Report actual outcomes and distinguish required work from extension work.

**Speaker Notes:**
Clarify HW 2's boundary: every student submits the redacted initial run record plus one concrete requirement motivated by setup/completion behavior (such as Slide 42's false `goal_achieved`), while the PostgreSQL/Langfuse stack remains an explicitly labeled extension.

---

## Slide 62: Homework 3 The historical CRS specification
### CIS 890 - Lecture 3
* **Author and context:** Patrick Stingley wrote this specification about 30 years ago.
* **System scope:** The Console Replacement System (CRS) includes hardware, interfaces, and operations.
* **Software obligations:** Its software, reliability, and maintainability sections constrain the implementation.
* Review the engineering obligations in their original system context.

**Speaker Notes:**
Introduce the instructor's real-world historical National Weather Service `CRS C-3` specification (~30 years old) to demonstrate the durability of rigorous specification principles. Assign the synopsis and focal sections `C.3.3`, `C.3.3.1`, `C.3.4.2`, and `C.3.4.3.2`.

---

## Slide 63: Selected CRS clauses for review
### CIS 890 - Lecture 3
* **C.3.3.1:** Modularity and recoverable errors in normal flow | Question: What evidence would show module boundaries and error paths?
* **C.3.4.2:** Problem priorities and corrections across builds | Question: Who decides which reported defects enter each build?
* **C.3.4.3.2:** Rebuild from source and compare code versions | Question: What environment record would make reproduction checkable?

**Speaker Notes:**
Use these three focal clauses to show that reproducible builds (`C.3.4.3.2`), defect triage governance (`C.3.4.2`), and recoverable error handling (`C.3.3.1`) predate modern DevOps and remain directly relevant to agentic software today.

---

## Slide 64: The CRS review submission
### CIS 890 - Lecture 3
* **Six clauses:** Identify six clauses by section and classify their obligations.
* **Verification plan:** Propose evidence for each and flag ambiguity or missing conditions.
* **Modernization:** Rewrite two for a modern project while preserving intent.
* Keep original meaning separate from proposed revisions.

**Speaker Notes:**
Outline HW 3's deliverable: analyze six clauses spanning functional behavior, interfaces, structure, performance/reliability, change control, and maintainability, rewrite two for a modern repo/CI workflow with verifiable checks, and conclude what agents can automate versus what still requires engineering judgment.

---

## Slide 65: Preparation for Week 4
### CIS 890 - Lecture 3
* **Flowchart evidence:** Bring fixture results and charts for the selected game functions.
* **CRS discussion:** Defend one clause interpretation and one proposed revision.
* **Agent harness:** Complete the agent-architecture series with the ReAct loop.
* The toolkit continues to grow through reviewed specifications.

**Speaker Notes:**
Wrap up by linking all three Week 3 deliverables into Week 4: `CodeFlow` charts become the first module in the Software Specifications Toolkit menu, `CRS C-3` grounds our discussion of `SWAM` SRS/ConOps, and Chapter 3 closes the agent-architecture series with ReAct loops and harnesses.

---

## First-Pass Readings (Seed List for Perplexity RLC Open-Access Search)

### Currently Cited in Syllabus / Slides
* **Mishra, N.** *The Agentic Engineer*, Chapter 2: *The Building Blocks* (pp. 19–44) & companion repo `github.com/knitesh/the-agentic-engineer-code` (`ch02-scaffold`). `[BOOK CLOSED/PAID; REPO OPEN — Verify Repo Milestone & Seek Open-Access Book Equivalent via RLC]`
* **Wiegers, K., & Beatty, J. (2013).** *Software Requirements* (3rd ed.) — Chapters 3–4 (`v7`; misattributed in `30 Nov` Subject Map). `[CLOSED / PAID — Seek Open-Access Equivalent via RLC]`
* **Instructor Course Artifacts:** `CRS C-3.docx`, `Agentic_setup.docx`, `Agentic_setup_Part_2.docx`, `Flowcharter by Spec.docx`. `[COURSE-PROVIDED]`

### Candidate Open-Access Replacements & Supplements `[VERIFY VIA PERPLEXITY RLC]`
* **Python Official Documentation — `ast` Module & Language Reference (Compound Statements: `if`, `for`, `while`, `break`, `continue`, `try`/`except`/`finally`):** Primary open-access semantic specification for `CodeFlow`'s Python analyzer.
* **Aho, Lam, Sethi, & Ullman / Open Compiler Construction Course Notes (Control-Flow Graphs & Basic Blocks, e.g., Cornell CS 6120 open textbook):** Open-access theoretical grounding separating syntax trees (AST) from control-flow graphs (CFG).
* **JSON Schema Specification (Draft 2020-12) & OpenAPI Specification:** Primary open-access standards grounding structured output contracts and boundary validation.
* **LangGraph / Pydantic / OpenTelemetry & Langfuse Official Docs + PostgreSQL/`pgvector` Documentation:** Open-access technical documentation for agent state graphs, schema validation, execution tracing, and checkpoint persistence.
