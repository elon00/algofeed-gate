import LeanVerify.Invariants
namespace LeanVerify
theorem algofeed_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algofeed_gateMint st amt val = none := by
  simp [algofeed_gateMint, hLock]

theorem algofeed_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algofeed_gateUnitCostWei) : algofeed_gateMint st amt val = none := by
  unfold algofeed_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem algofeed_gate_zero_owner_rejected (st : ContractState) :
    algofeed_gateAcceptOwner st 0 = none := by
  simp [algofeed_gateAcceptOwner]
end LeanVerify
