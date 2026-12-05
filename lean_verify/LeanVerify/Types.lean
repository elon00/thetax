-- Grounded in thetax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thetaxUnitCostWei : Nat := 1
def thetaxMaxCap : Nat := 10000
def thetaxDecimals : Nat := 9
inductive ThetaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
