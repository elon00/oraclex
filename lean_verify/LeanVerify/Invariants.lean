import LeanVerify.Transitions
namespace LeanVerify
def oraclexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= oraclexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
