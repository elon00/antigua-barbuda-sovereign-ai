import LeanVerify.Transitions
namespace LeanVerify
def antigua_barbuda_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= antigua_barbuda_sovereign_aiQuotaCap
end LeanVerify
