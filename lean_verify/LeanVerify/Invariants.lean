import LeanVerify.Transitions
namespace LeanVerify
def surezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= surezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
