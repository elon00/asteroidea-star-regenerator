import LeanVerify.Invariants
namespace LeanVerify
theorem asteroidea_star_regenerator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : asteroidea_star_regeneratorMint st amt val = none := by
  simp [asteroidea_star_regeneratorMint, hLock]

theorem asteroidea_star_regenerator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * asteroidea_star_regeneratorUnitCostWei) : asteroidea_star_regeneratorMint st amt val = none := by
  unfold asteroidea_star_regeneratorMint
  simp [Nat.not_le_of_lt hUnder]

theorem asteroidea_star_regenerator_zero_owner_rejected (st : ContractState) :
    asteroidea_star_regeneratorAcceptOwner st 0 = none := by
  simp [asteroidea_star_regeneratorAcceptOwner]
end LeanVerify
