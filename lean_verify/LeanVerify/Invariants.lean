import LeanVerify.Transitions
namespace LeanVerify
def zkrollSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkrollMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
