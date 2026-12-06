import LeanVerify.Correctness
namespace LeanVerify
def lemur_arbiter_runtimeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lemur_arbiter_runtimeMint lemur_arbiter_runtimeInit 2 (2 * lemur_arbiter_runtimeUnitCostWei)).isSome = true := by decide
example : lemur_arbiter_runtimeMint { lemur_arbiter_runtimeInit with locked := 2 } 1 lemur_arbiter_runtimeUnitCostWei = none := by decide
example : lemur_arbiter_runtimeAcceptOwner lemur_arbiter_runtimeInit 0 = none := by decide
end LeanVerify
