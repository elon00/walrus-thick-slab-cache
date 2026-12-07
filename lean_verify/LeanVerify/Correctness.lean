import LeanVerify.Security
namespace LeanVerify
theorem walrus_thick_slab_cache_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : walrus_thick_slab_cacheMint st amt val = some st') :
    st'.totalSupply <= walrus_thick_slab_cacheMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold walrus_thick_slab_cacheMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem walrus_thick_slab_cache_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : walrus_thick_slab_cacheMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold walrus_thick_slab_cacheMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
