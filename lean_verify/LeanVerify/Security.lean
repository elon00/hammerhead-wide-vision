import LeanVerify.Invariants
namespace LeanVerify
theorem hammerhead_wide_vision_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hammerhead_wide_visionMint st amt val = none := by
  simp [hammerhead_wide_visionMint, hLock]

theorem hammerhead_wide_vision_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hammerhead_wide_visionUnitCostWei) : hammerhead_wide_visionMint st amt val = none := by
  unfold hammerhead_wide_visionMint
  simp [Nat.not_le_of_lt hUnder]

theorem hammerhead_wide_vision_zero_owner_rejected (st : ContractState) :
    hammerhead_wide_visionAcceptOwner st 0 = none := by
  simp [hammerhead_wide_visionAcceptOwner]
end LeanVerify
