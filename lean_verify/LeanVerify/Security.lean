import LeanVerify.Invariants
namespace LeanVerify
theorem algofeed_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algofeed_runMint st amt val = none := by
  simp [algofeed_runMint, hLock]

theorem algofeed_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algofeed_runUnitCostWei) : algofeed_runMint st amt val = none := by
  unfold algofeed_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem algofeed_run_zero_owner_rejected (st : ContractState) :
    algofeed_runAcceptOwner st 0 = none := by
  simp [algofeed_runAcceptOwner]
end LeanVerify
