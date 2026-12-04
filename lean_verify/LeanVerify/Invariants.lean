import LeanVerify.Transitions
namespace LeanVerify
def psionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= psionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
