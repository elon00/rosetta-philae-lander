-- Grounded in rosetta-philae-lander (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rosetta_philae_landerUnitCostWei : Nat := 100000
def rosetta_philae_landerMaxCap : Nat := 10000
def rosetta_philae_landerDecimals : Nat := 18
inductive RosettaPhilaeLanderErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
