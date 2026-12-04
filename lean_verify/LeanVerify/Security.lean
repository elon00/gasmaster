import LeanVerify.Invariants
namespace LeanVerify
theorem gasmaster_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gasmasterMint st amt val = none := by
  simp [gasmasterMint, hLock]

theorem gasmaster_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gasmasterUnitCostWei) : gasmasterMint st amt val = none := by
  unfold gasmasterMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasmaster_zero_owner_rejected (st : ContractState) :
    gasmasterAcceptOwner st 0 = none := by
  simp [gasmasterAcceptOwner]
end LeanVerify
