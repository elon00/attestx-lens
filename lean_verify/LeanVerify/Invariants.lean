import LeanVerify.Transitions
namespace LeanVerify
def attestx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= attestx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
