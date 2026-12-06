-- Grounded in hammerhead-wide-vision (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hammerhead_wide_visionUnitCostWei : Nat := 100000
def hammerhead_wide_visionMaxCap : Nat := 10000
def hammerhead_wide_visionDecimals : Nat := 18
inductive HammerheadWideVisionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
