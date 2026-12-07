import LeanVerify.Invariants
namespace LeanVerify
theorem lemur_arbiter_runtime_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lemur_arbiter_runtimeMint st amt val = none := by
  simp [lemur_arbiter_runtimeMint, hLock]

theorem lemur_arbiter_runtime_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lemur_arbiter_runtimeUnitCostWei) : lemur_arbiter_runtimeMint st amt val = none := by
  unfold lemur_arbiter_runtimeMint
  simp [Nat.not_le_of_lt hUnder]

theorem lemur_arbiter_runtime_zero_owner_rejected (st : ContractState) :
    lemur_arbiter_runtimeAcceptOwner st 0 = none := by
  simp [lemur_arbiter_runtimeAcceptOwner]
end LeanVerify
