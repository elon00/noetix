import LeanVerify.Transitions
namespace LeanVerify
def noetixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= noetixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
