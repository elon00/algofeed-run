import LeanVerify.Transitions
namespace LeanVerify
def algofeed_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algofeed_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
