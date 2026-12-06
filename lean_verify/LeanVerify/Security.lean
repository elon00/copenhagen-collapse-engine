import LeanVerify.Invariants
namespace LeanVerify
theorem copenhagen_collapse_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : copenhagen_collapse_engineMint st amt val = none := by
  simp [copenhagen_collapse_engineMint, hLock]

theorem copenhagen_collapse_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * copenhagen_collapse_engineUnitCostWei) : copenhagen_collapse_engineMint st amt val = none := by
  unfold copenhagen_collapse_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem copenhagen_collapse_engine_zero_owner_rejected (st : ContractState) :
    copenhagen_collapse_engineAcceptOwner st 0 = none := by
  simp [copenhagen_collapse_engineAcceptOwner]
end LeanVerify
