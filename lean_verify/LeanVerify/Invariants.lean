import LeanVerify.Transitions
namespace LeanVerify
def copenhagen_collapse_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= copenhagen_collapse_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
