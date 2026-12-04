import LeanVerify.Invariants
namespace LeanVerify
theorem equit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : equitMint st amt val = none := by
  simp [equitMint, hLock]

theorem equit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * equitUnitCostWei) : equitMint st amt val = none := by
  unfold equitMint
  simp [Nat.not_le_of_lt hUnder]

theorem equit_zero_owner_rejected (st : ContractState) :
    equitAcceptOwner st 0 = none := by
  simp [equitAcceptOwner]
end LeanVerify
