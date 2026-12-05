import LeanVerify.Invariants
namespace LeanVerify
theorem attestx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : attestx_lensMint st amt val = none := by
  simp [attestx_lensMint, hLock]

theorem attestx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * attestx_lensUnitCostWei) : attestx_lensMint st amt val = none := by
  unfold attestx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem attestx_lens_zero_owner_rejected (st : ContractState) :
    attestx_lensAcceptOwner st 0 = none := by
  simp [attestx_lensAcceptOwner]
end LeanVerify
