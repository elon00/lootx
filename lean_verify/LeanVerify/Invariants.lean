import LeanVerify.Transitions
namespace LeanVerify
def lootxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lootxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
