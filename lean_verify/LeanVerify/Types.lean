-- Grounded in asteroidea-star-regenerator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def asteroidea_star_regeneratorUnitCostWei : Nat := 100000
def asteroidea_star_regeneratorMaxCap : Nat := 10000
def asteroidea_star_regeneratorDecimals : Nat := 18
inductive AsteroideaStarRegeneratorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
