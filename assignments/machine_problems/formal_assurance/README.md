# Supplemental formal assurance exercises — Criteria 3 and 4

**Status:** Proposed instructor supplement, 18 December 2026. The authoritative syllabus and grading allocation are unchanged. The supplied Alloy and Lean source must be run in the Software Factory and accepted by the instructor before either exercise is reported as completed or made mandatory. The Python reference checks were run on 18 December: three tests passed.

## Why these exercises exist

Use the least costly evidence that addresses the specification risk. Routine Ruff, pytest, contracts and specification-derived acceptance tests remain the default. Model composition and proof are targeted at obligations for which ordinary tests or independently correct components may leave an assurance gap. The task is specifying, selecting, interpreting and tracing evidence, not writing a verification engine.

### Exercise A — Checked architectural composition (Week 7/8, suggested 30–40 min)

**Policy P-12:** Only an authorized reviewer of the current revision may approve a requirement.

| Identifier | Component / obligation |
| --- | --- |
| REQ-17 | Reject approvals that lack authorization or refer to a stale revision. |
| C-GW-G1 | Review Gateway forwards if and only if reviewer is authorized and revision current. |
| C-STORE-A1 | Approval Store assumes every forwarded request has authorization and the current revision. |
| C-STORE-G1 | In this model the store accepts exactly forwarded requests. |
| COMP-01 | Gateway guarantee must imply store assumption at the interface. |
| SAFE-01 | Composition never accepts unauthorized or stale requests. |

The gateway and store are separate components. The Boolean flags abstract validated identity and revision; no authentication implementation, transport failure, concurrent edits or direct-store bypass is modeled. Discuss which additional requirements would be needed for a real deployment.

1. Open [approval_contracts.als](approval_contracts.als) in the Alloy Analyzer already used in Week 8.
2. Independently predict all five command outcomes **before** execution.
3. Run `validApproval` and `staleRejection`. Expected: satisfying instances (non-vacuity and rejection witness).
4. Check `ContractCompatibility` and `ComposedSafety`. Expected: no counterexample within the stated scope.
5. Check `WeakGatewaySafety`. Expected: a counterexample where authorization is Yes but revision is No, forwarded and accepted are Yes. Explain exactly which upstream guarantee no longer discharges the downstream assumption.
6. Restore the correct gateway and rerun. Propose one interface change and decide which model properties and tests need to change. Preserve the safety requirement.
7. Submit the component contract table, requirements trace, model, version/scope, actual Analyzer results/counterexample, and accept/revise/reject decision.

A no-counterexample result is bounded model evidence, not an implementation or deployment proof. The students demonstrate interoperability of formal component obligations, not merely payload/schema validity.

### Exercise B — Source-level invariant, termination and refinement (Week 12/13, suggested 35–45 min)

**REQ-COUNT-01:** Given a finite list of reviewed Boolean approval decisions, return the number marked approved. Empty input returns zero; non-approved records contribute zero. No team identity/revision semantics are assumed here; they are covered by Exercise A.

Use [approval_count.lean](approval_count.lean), a small executable Lean module with a declarative mathematical count specification and a distinct tail-recursive implementation.

- **INV-01:** For every suffix and accumulator, the result of continuing the traversal equals the existing count plus the specified count of the suffix. At each recursive step, the accumulated approved prefix grows and the remaining suffix shrinks. At exit, the suffix is empty.
- **TERM-01:** The list length is a natural-number variant that strictly decreases at each recursive call; the base case terminates. Lean checks the actual recursive implementation.
- **REF-01:** Starting at zero, the implementation returns precisely the mathematical specification for every finite Boolean list.

1. Review the requirement, independently state the invariant and decreasing measure, then inspect the implementation.
2. In an environment with Lean 4, execute `lean approval_count.lean`. Record the Lean version, output and exit code. Expected evaluations: 0 and 2. Confirm the file contains no `sorry` or unapproved axiom and inspect the printed theorem axioms.
3. Explain the invariant proof base case and induction step; identify why the recursive call terminates. The theorem is about the executable Lean source, not just a theorem independent of code.
4. Mutate **only** the implementation: ignore each approved entry's contribution to the accumulator. Keep the specification and theorem unchanged. Run Lean again; expect proof rejection. Record the actual output, restore the correct implementation, and recheck.
5. Examine the corresponding Python traversal in [reference_checks.py](reference_checks.py). Run `python reference_checks.py`. Compare the Lean function's accumulator and remaining suffix to Python's `acc` and the loop's unprocessed records. State explicitly that these finite Python tests are correspondence evidence, **not** a machine-checked proof of the Python implementation or a Rust implementation.
6. Submit requirement-to-specification-to-source-to-theorem crosswalk, proof and mutation logs, termination argument, actual Python results, and a recommendation on whether to reuse the verified Lean module or invest in a proof of another language's implementation.

If the instructor specifically requires a proof of the Python/Rust production implementation rather than a checked executable Lean implementation with an explicit correspondence argument, this exercise does not by itself establish that stronger requirement. Escalate that distinction instead of claiming equivalence.

## Evidence and limitations

- Python reference model: three tests passed locally: complete four-state Boolean interface input enumeration, a seeded weak-gateway counterexample, and 511 Boolean lists of length 0–8 for the Python count. This is finite evidence only.
- Alloy and Lean: expected outcomes are specified; **not executed in this environment**. Validate both within the existing advanced Software Factory before recording pass.
- No student has been credited for completing these exercises; no formal-methods course rubric score has been assigned.
- Existing ordinary testing and formal checking exercises remain unchanged. No additional verification tool installation or separate project is proposed.

Tool references: [Alloy commands and scopes](https://alloy.readthedocs.io/en/latest/language/commands.html) and [Lean induction, recursion and termination](https://lean-lang.org/theorem_proving_in_lean4/Induction-and-Recursion/).
