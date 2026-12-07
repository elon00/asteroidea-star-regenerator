import LeanVerify.State
namespace LeanVerify
def asteroidea_star_regeneratorMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * asteroidea_star_regeneratorUnitCostWei then none
  else if st.totalSupply + amount > asteroidea_star_regeneratorMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def asteroidea_star_regeneratorAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
