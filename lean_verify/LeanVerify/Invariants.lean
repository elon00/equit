import LeanVerify.Transitions
namespace LeanVerify
def equitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= equitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
