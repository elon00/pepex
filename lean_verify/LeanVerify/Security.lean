import LeanVerify.Invariants
namespace LeanVerify
theorem pepex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pepexMint st amt val = none := by
  simp [pepexMint, hLock]

theorem pepex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pepexUnitCostWei) : pepexMint st amt val = none := by
  unfold pepexMint
  simp [Nat.not_le_of_lt hUnder]

theorem pepex_zero_owner_rejected (st : ContractState) :
    pepexAcceptOwner st 0 = none := by
  simp [pepexAcceptOwner]
end LeanVerify
