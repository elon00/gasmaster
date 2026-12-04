import LeanVerify.Transitions
namespace LeanVerify
def gasmasterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gasmasterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
