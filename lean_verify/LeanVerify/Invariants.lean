import LeanVerify.Transitions
namespace LeanVerify
def corxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= corxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
