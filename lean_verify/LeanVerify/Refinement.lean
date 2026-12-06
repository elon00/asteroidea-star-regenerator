import LeanVerify.Correctness
namespace LeanVerify
def asteroidea_star_regeneratorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (asteroidea_star_regeneratorMint asteroidea_star_regeneratorInit 2 (2 * asteroidea_star_regeneratorUnitCostWei)).isSome = true := by decide
example : asteroidea_star_regeneratorMint { asteroidea_star_regeneratorInit with locked := 2 } 1 asteroidea_star_regeneratorUnitCostWei = none := by decide
example : asteroidea_star_regeneratorAcceptOwner asteroidea_star_regeneratorInit 0 = none := by decide
end LeanVerify
