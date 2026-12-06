import LeanVerify.State
namespace LeanVerify
def walrus_thick_slab_cacheMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * walrus_thick_slab_cacheUnitCostWei then none
  else if st.totalSupply + amount > walrus_thick_slab_cacheMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def walrus_thick_slab_cacheAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
