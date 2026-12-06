import LeanVerify.Correctness
namespace LeanVerify
def rosetta_philae_landerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rosetta_philae_landerMint rosetta_philae_landerInit 2 (2 * rosetta_philae_landerUnitCostWei)).isSome = true := by decide
example : rosetta_philae_landerMint { rosetta_philae_landerInit with locked := 2 } 1 rosetta_philae_landerUnitCostWei = none := by decide
example : rosetta_philae_landerAcceptOwner rosetta_philae_landerInit 0 = none := by decide
end LeanVerify
