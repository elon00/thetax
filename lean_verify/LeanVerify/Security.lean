import LeanVerify.Invariants
namespace LeanVerify
theorem thetax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thetaxMint st amt val = none := by
  simp [thetaxMint, hLock]

theorem thetax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thetaxUnitCostWei) : thetaxMint st amt val = none := by
  unfold thetaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem thetax_zero_owner_rejected (st : ContractState) :
    thetaxAcceptOwner st 0 = none := by
  simp [thetaxAcceptOwner]
end LeanVerify
