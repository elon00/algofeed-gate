import LeanVerify.Transitions
namespace LeanVerify
def algofeed_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algofeed_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
