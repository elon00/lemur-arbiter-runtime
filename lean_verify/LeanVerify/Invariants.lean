import LeanVerify.Transitions
namespace LeanVerify
def lemur_arbiter_runtimeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lemur_arbiter_runtimeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
