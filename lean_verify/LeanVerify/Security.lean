import LeanVerify.Invariants
namespace LeanVerify
theorem oraclex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : oraclexMint st amt val = none := by
  simp [oraclexMint, hLock]

theorem oraclex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * oraclexUnitCostWei) : oraclexMint st amt val = none := by
  unfold oraclexMint
  simp [Nat.not_le_of_lt hUnder]

theorem oraclex_zero_owner_rejected (st : ContractState) :
    oraclexAcceptOwner st 0 = none := by
  simp [oraclexAcceptOwner]
end LeanVerify
