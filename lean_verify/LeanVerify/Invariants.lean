import LeanVerify.Transitions
namespace LeanVerify
def carbongreenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= carbongreenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
