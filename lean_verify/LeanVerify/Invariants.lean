import LeanVerify.Transitions
namespace LeanVerify
def swarmx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= swarmx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
