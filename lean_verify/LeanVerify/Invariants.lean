import LeanVerify.Transitions
namespace LeanVerify
def parzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= parzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
