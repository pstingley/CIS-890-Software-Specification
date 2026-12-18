module approval_contracts

abstract sig Truth {}
one sig Yes, No extends Truth {}

sig Request {
  authorized: one Truth,
  currentRevision: one Truth
}
sig Attempt {
  req: one Request,
  forwarded: one Truth,
  accepted: one Truth
}

// C-STORE-A1: authorized review of the current revision.
pred storeAssumption[a: Attempt] {
  a.req.authorized = Yes
  a.req.currentRevision = Yes
}

// C-GW-G1: forward if and only if the request meets the contract.
pred gatewayCorrect[a: Attempt] {
  (a.forwarded = Yes) iff
    (a.req.authorized = Yes and a.req.currentRevision = Yes)
}

// C-STORE-G1: accept precisely forwarded requests in this abstraction.
// The store relies on the gateway's guarantee; no bypass is modeled.
pred storeBehavior[a: Attempt] {
  (a.accepted = Yes) iff (a.forwarded = Yes)
}

// Mutation: gateway mistakenly stops checking the reviewed revision.
pred gatewayWeak[a: Attempt] {
  (a.forwarded = Yes) iff (a.req.authorized = Yes)
}

assert ContractCompatibility {
  all a: Attempt |
    (gatewayCorrect[a] and a.forwarded = Yes) implies storeAssumption[a]
}

assert ComposedSafety {
  all a: Attempt |
    (gatewayCorrect[a] and storeBehavior[a] and a.accepted = Yes)
      implies storeAssumption[a]
}

assert WeakGatewaySafety {
  all a: Attempt |
    (gatewayWeak[a] and storeBehavior[a] and a.accepted = Yes)
      implies storeAssumption[a]
}

validApproval: run {
  some a: Attempt | gatewayCorrect[a] and storeBehavior[a]
    and a.accepted = Yes
} for 4 but exactly 1 Request, exactly 1 Attempt

staleRejection: run {
  some a: Attempt | gatewayCorrect[a] and storeBehavior[a]
    and a.req.authorized = Yes and a.req.currentRevision = No
    and a.accepted = No
} for 4 but exactly 1 Request, exactly 1 Attempt

check ContractCompatibility for 4 but exactly 1 Request, exactly 1 Attempt
check ComposedSafety for 4 but exactly 1 Request, exactly 1 Attempt
check WeakGatewaySafety for 4 but exactly 1 Request, exactly 1 Attempt
