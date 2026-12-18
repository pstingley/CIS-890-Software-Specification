import Lean

namespace ApprovalCount

-- Declarative specification: every approved record contributes one.
def specification : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + specification bs

-- Executable implementation: a tail-recursive traversal, equivalent
-- in control structure to a loop over the unprocessed suffix.
def countLoop : List Bool → Nat → Nat
  | [], acc => acc
  | b :: bs, acc => countLoop bs (acc + (if b then 1 else 0))

def countApproved (records : List Bool) : Nat :=
  countLoop records 0

-- INV-01: the result is the already counted prefix plus the count
-- specified for the remaining suffix. Induction is over the suffix.
theorem loopInvariant (remaining : List Bool) (acc : Nat) :
    countLoop remaining acc = acc + specification remaining := by
  induction remaining generalizing acc with
  | nil => simp [countLoop, specification]
  | cons b bs ih =>
    simp only [countLoop, specification]
    rw [ih]
    omega

-- TERM-01: each recursive iteration consumes exactly one list cell.
-- Lean's structural recursion checker accepts countLoop on this basis.
theorem decreases (b : Bool) (bs : List Bool) :
    bs.length < (b :: bs).length := by
  simp

-- REF-01: the executable Lean function refines the specification.
theorem implementationRefinesSpec (records : List Bool) :
    countApproved records = specification records := by
  unfold countApproved
  rw [loopInvariant]
  simp

#eval countApproved []
#eval countApproved [true, false, true]
#print axioms loopInvariant
#print axioms implementationRefinesSpec

end ApprovalCount
