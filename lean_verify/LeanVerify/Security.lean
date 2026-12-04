import LeanVerify.Invariants
namespace LeanVerify
theorem discret_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : discretMint st amt val = none := by
  simp [discretMint, hLock]

theorem discret_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * discretUnitCostWei) : discretMint st amt val = none := by
  unfold discretMint
  simp [Nat.not_le_of_lt hUnder]

theorem discret_zero_owner_rejected (st : ContractState) :
    discretAcceptOwner st 0 = none := by
  simp [discretAcceptOwner]
end LeanVerify
