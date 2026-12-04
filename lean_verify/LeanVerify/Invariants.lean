import LeanVerify.Transitions
namespace LeanVerify
def watchSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= watchMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
