import LeanVerify.Correctness
namespace LeanVerify
def parzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (parzMint parzInit 2 (2 * parzUnitCostWei)).isSome = true := by decide
example : parzMint { parzInit with locked := 2 } 1 parzUnitCostWei = none := by decide
example : parzAcceptOwner parzInit 0 = none := by decide
end LeanVerify
