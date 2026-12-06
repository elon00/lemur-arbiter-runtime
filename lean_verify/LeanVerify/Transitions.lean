import LeanVerify.State
namespace LeanVerify
def lemur_arbiter_runtimeMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * lemur_arbiter_runtimeUnitCostWei then none
  else if st.totalSupply + amount > lemur_arbiter_runtimeMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def lemur_arbiter_runtimeAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
