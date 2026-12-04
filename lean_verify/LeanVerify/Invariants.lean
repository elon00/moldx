import LeanVerify.Transitions
namespace LeanVerify
def moldxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= moldxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
