import LeanVerify.Transitions
namespace LeanVerify
def hammerhead_wide_visionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hammerhead_wide_visionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
