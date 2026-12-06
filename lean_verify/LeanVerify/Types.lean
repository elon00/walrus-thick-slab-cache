-- Grounded in walrus-thick-slab-cache (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def walrus_thick_slab_cacheUnitCostWei : Nat := 100000
def walrus_thick_slab_cacheMaxCap : Nat := 10000
def walrus_thick_slab_cacheDecimals : Nat := 18
inductive WalrusThickSlabCacheErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
