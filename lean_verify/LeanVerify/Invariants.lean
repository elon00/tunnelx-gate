import LeanVerify.Transitions
namespace LeanVerify
def tunnelx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tunnelx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
