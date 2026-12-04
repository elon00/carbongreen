import LeanVerify.Invariants
namespace LeanVerify
theorem carbongreen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : carbongreenMint st amt val = none := by
  simp [carbongreenMint, hLock]

theorem carbongreen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * carbongreenUnitCostWei) : carbongreenMint st amt val = none := by
  unfold carbongreenMint
  simp [Nat.not_le_of_lt hUnder]

theorem carbongreen_zero_owner_rejected (st : ContractState) :
    carbongreenAcceptOwner st 0 = none := by
  simp [carbongreenAcceptOwner]
end LeanVerify
