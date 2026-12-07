import LeanVerify.Correctness
namespace LeanVerify
def walrus_thick_slab_cacheInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (walrus_thick_slab_cacheMint walrus_thick_slab_cacheInit 2 (2 * walrus_thick_slab_cacheUnitCostWei)).isSome = true := by decide
example : walrus_thick_slab_cacheMint { walrus_thick_slab_cacheInit with locked := 2 } 1 walrus_thick_slab_cacheUnitCostWei = none := by decide
example : walrus_thick_slab_cacheAcceptOwner walrus_thick_slab_cacheInit 0 = none := by decide
end LeanVerify
