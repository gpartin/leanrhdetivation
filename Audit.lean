import LeanRHDerivation
import C19Core.Stationarity
import Mathlib.NumberTheory.LSeries.RiemannZeta

-- These checks locate the upstream action, its two equations and the goal.
#check LeanDirac.normalizedSubstrateC19Lagrangian
#check LeanDirac.substrate_action_variation
#check LeanEinstein.Stage1.equations_of_motion
#check LeanGauge.advance_reverse
#print RiemannHypothesis

open Lean in
run_cmd do
  let env ← getEnv
  let mods := env.header.moduleNames
  for name in mods do
    let s := name.toString
    if s == "LeanPool" || s.startsWith "LeanPool." || s.startsWith "OAI." ||
       s.startsWith "New." || s.startsWith "Lib." || s.contains "RiemannHypothesis" then
      throwError "Unexpected proof import {name}"
  logInfo m!"Checked {mods.size} transitive module names against the exclusion list."
  let decls := [
    ``LeanRHDerivation.weight_eq, ``LeanRHDerivation.frame,
    ``LeanRHDerivation.recover, ``LeanRHDerivation.sample_dvd_iff,
    ``LeanRHDerivation.minors_dvd_iff, ``LeanRHDerivation.unrestricted_next,
    ``LeanRHDerivation.unrestricted_minors_iff, ``LeanRHDerivation.rate_gap,
    ``LeanRHDerivation.rate_comparison, ``LeanRHDerivation.common_window,
    ``LeanRHDerivation.transfer_surplus]
  for decl in decls do
    let axs ← collectAxioms decl
    for ax in axs do
      unless [``propext, ``Classical.choice, ``Quot.sound].contains ax do
        throwError "Unexpected axiom {ax} in {decl}"
    logInfo m!"{decl} uses {axs}"
