import LeanVerify.Invariants
namespace LeanVerify
theorem moldx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : moldxMint st amt val = none := by
  simp [moldxMint, hLock]

theorem moldx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * moldxUnitCostWei) : moldxMint st amt val = none := by
  unfold moldxMint
  simp [Nat.not_le_of_lt hUnder]

theorem moldx_zero_owner_rejected (st : ContractState) :
    moldxAcceptOwner st 0 = none := by
  simp [moldxAcceptOwner]
end LeanVerify
