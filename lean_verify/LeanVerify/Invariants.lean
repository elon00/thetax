import LeanVerify.Transitions
namespace LeanVerify
def thetaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thetaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
