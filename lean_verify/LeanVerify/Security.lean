import LeanVerify.Invariants
namespace LeanVerify
theorem walrus_thick_slab_cache_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : walrus_thick_slab_cacheMint st amt val = none := by
  simp [walrus_thick_slab_cacheMint, hLock]

theorem walrus_thick_slab_cache_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * walrus_thick_slab_cacheUnitCostWei) : walrus_thick_slab_cacheMint st amt val = none := by
  unfold walrus_thick_slab_cacheMint
  simp [Nat.not_le_of_lt hUnder]

theorem walrus_thick_slab_cache_zero_owner_rejected (st : ContractState) :
    walrus_thick_slab_cacheAcceptOwner st 0 = none := by
  simp [walrus_thick_slab_cacheAcceptOwner]
end LeanVerify
