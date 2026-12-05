import LeanVerify.Invariants
namespace LeanVerify
theorem silox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : siloxMint st amt val = none := by
  simp [siloxMint, hLock]

theorem silox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * siloxUnitCostWei) : siloxMint st amt val = none := by
  unfold siloxMint
  simp [Nat.not_le_of_lt hUnder]

theorem silox_zero_owner_rejected (st : ContractState) :
    siloxAcceptOwner st 0 = none := by
  simp [siloxAcceptOwner]
end LeanVerify
