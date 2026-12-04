import LeanVerify.Transitions
namespace LeanVerify
def siloxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= siloxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
