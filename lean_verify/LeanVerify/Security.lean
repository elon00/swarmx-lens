import LeanVerify.Invariants
namespace LeanVerify
theorem swarmx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : swarmx_lensMint st amt val = none := by
  simp [swarmx_lensMint, hLock]

theorem swarmx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * swarmx_lensUnitCostWei) : swarmx_lensMint st amt val = none := by
  unfold swarmx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem swarmx_lens_zero_owner_rejected (st : ContractState) :
    swarmx_lensAcceptOwner st 0 = none := by
  simp [swarmx_lensAcceptOwner]
end LeanVerify
