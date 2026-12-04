-- Grounded in reserv (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def reservUnitCostWei : Nat := 1
def reservMaxCap : Nat := 10000
def reservDecimals : Nat := 9
inductive ReservErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
