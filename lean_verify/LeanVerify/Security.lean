import LeanVerify.Invariants
namespace LeanVerify
theorem noetix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : noetixMint st amt val = none := by
  simp [noetixMint, hLock]

theorem noetix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * noetixUnitCostWei) : noetixMint st amt val = none := by
  unfold noetixMint
  simp [Nat.not_le_of_lt hUnder]

theorem noetix_zero_owner_rejected (st : ContractState) :
    noetixAcceptOwner st 0 = none := by
  simp [noetixAcceptOwner]
end LeanVerify
