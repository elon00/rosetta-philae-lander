import LeanVerify.Invariants
namespace LeanVerify
theorem rosetta_philae_lander_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rosetta_philae_landerMint st amt val = none := by
  simp [rosetta_philae_landerMint, hLock]

theorem rosetta_philae_lander_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rosetta_philae_landerUnitCostWei) : rosetta_philae_landerMint st amt val = none := by
  unfold rosetta_philae_landerMint
  simp [Nat.not_le_of_lt hUnder]

theorem rosetta_philae_lander_zero_owner_rejected (st : ContractState) :
    rosetta_philae_landerAcceptOwner st 0 = none := by
  simp [rosetta_philae_landerAcceptOwner]
end LeanVerify
