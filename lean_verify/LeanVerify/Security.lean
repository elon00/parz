import LeanVerify.Invariants
namespace LeanVerify
theorem parz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : parzMint st amt val = none := by
  simp [parzMint, hLock]

theorem parz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * parzUnitCostWei) : parzMint st amt val = none := by
  unfold parzMint
  simp [Nat.not_le_of_lt hUnder]

theorem parz_zero_owner_rejected (st : ContractState) :
    parzAcceptOwner st 0 = none := by
  simp [parzAcceptOwner]
end LeanVerify
