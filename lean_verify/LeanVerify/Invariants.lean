import LeanVerify.Transitions
namespace LeanVerify
def galileo_jovian_relaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= galileo_jovian_relayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
