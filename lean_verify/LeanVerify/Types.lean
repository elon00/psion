-- Grounded in psion (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def psionUnitCostWei : Nat := 1
def psionMaxCap : Nat := 10000
def psionDecimals : Nat := 9
inductive PsionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
