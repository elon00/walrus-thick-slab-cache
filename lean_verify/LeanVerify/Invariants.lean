import LeanVerify.Transitions
namespace LeanVerify
def walrus_thick_slab_cacheSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= walrus_thick_slab_cacheMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
