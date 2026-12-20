import Riemann.ResidueBridge

namespace Riemann

/-- A finite arithmetic pedigree: `value` is an inherited repetition of one
primitive founder. Primality of the founder is checked separately in the
concrete finite certificates below. -/
structure PrimePowerPedigree where
  value : Nat
  founder : Nat
  exponent : Nat
  exponent_at_least_two : 2 ≤ exponent
  inherited_value : value = founder ^ exponent
  deriving Repr

def pedigree25 : PrimePowerPedigree where
  value := 25
  founder := 5
  exponent := 2
  exponent_at_least_two := by decide
  inherited_value := by decide

def pedigree49 : PrimePowerPedigree where
  value := 49
  founder := 7
  exponent := 2
  exponent_at_least_two := by decide
  inherited_value := by decide

def pedigree121 : PrimePowerPedigree where
  value := 121
  founder := 11
  exponent := 2
  exponent_at_least_two := by decide
  inherited_value := by decide

def pedigree125 : PrimePowerPedigree where
  value := 125
  founder := 5
  exponent := 3
  exponent_at_least_two := by decide
  inherited_value := by decide

def pedigree169 : PrimePowerPedigree where
  value := 169
  founder := 13
  exponent := 2
  exponent_at_least_two := by decide
  inherited_value := by decide

/-- The five repeated-lineage candidates appearing in the 61 complete local
return profiles of the 63-crossing record. -/
def measuredPrimePowerPedigrees : List PrimePowerPedigree :=
  [pedigree25, pedigree49, pedigree121, pedigree125, pedigree169]

theorem measured_prime_power_values_are_exact :
    measuredPrimePowerPedigrees.map (fun pedigree => pedigree.value) =
      [25, 49, 121, 125, 169] := by
  rfl

theorem measured_prime_power_founders_are_exact :
    measuredPrimePowerPedigrees.map (fun pedigree => pedigree.founder) =
      [5, 7, 11, 5, 13] := by
  rfl

/-- The corresponding locations in the already proved mod-six return fiber. -/
def state25 : ReturnFiberState := ⟨4, .positive⟩
def state49 : ReturnFiberState := ⟨8, .positive⟩
def state121 : ReturnFiberState := ⟨20, .positive⟩
def state125 : ReturnFiberState := ⟨20, .negative⟩
def state169 : ReturnFiberState := ⟨28, .positive⟩

theorem measured_prime_powers_have_exact_return_fiber_locations :
    [state25, state49, state121, state125, state169].map
        ReturnFiberState.candidateNumber =
      [25, 49, 121, 125, 169] := by
  decide

/-- A mixed pedigree remains distinct from a repetition of one founder. -/
def mixed35 : Nat := 5 * 7

theorem thirty_five_combines_two_founder_values : mixed35 = 35 := by
  decide

/-- A finite executable atom test: no divisor from `2` through `n-1`. -/
def isMultiplicativeAtom (n : Nat) : Bool :=
  decide (2 ≤ n) && (List.range n).all (fun divisor =>
    if divisor < 2 then true else decide (n % divisor ≠ 0))

/-- A founder prime controls one sieve generation from its square up to the
square of the next founder. The stop of one stage is the start of the next. -/
structure SieveFounderStage where
  founder : Nat
  nextFounder : Nat
  founderAtom : isMultiplicativeAtom founder = true
  nextFounderAtom : isMultiplicativeAtom nextFounder = true
  founderBeforeNext : founder < nextFounder

def SieveFounderStage.start (stage : SieveFounderStage) : Nat :=
  stage.founder ^ 2

def SieveFounderStage.stop (stage : SieveFounderStage) : Nat :=
  stage.nextFounder ^ 2

def stage5 : SieveFounderStage where
  founder := 5
  nextFounder := 7
  founderAtom := by decide
  nextFounderAtom := by decide
  founderBeforeNext := by decide

def stage7 : SieveFounderStage where
  founder := 7
  nextFounder := 11
  founderAtom := by decide
  nextFounderAtom := by decide
  founderBeforeNext := by decide

def stage11 : SieveFounderStage where
  founder := 11
  nextFounder := 13
  founderAtom := by decide
  nextFounderAtom := by decide
  founderBeforeNext := by decide

def stage13 : SieveFounderStage where
  founder := 13
  nextFounder := 17
  founderAtom := by decide
  nextFounderAtom := by decide
  founderBeforeNext := by decide

def measuredSieveStages : List SieveFounderStage :=
  [stage5, stage7, stage11, stage13]

theorem measured_sieve_frontiers_are_exact :
    measuredSieveStages.map SieveFounderStage.start =
      [25, 49, 121, 169] := by
  rfl

theorem adjacent_sieve_stages_share_their_boundary :
    stage5.stop = stage7.start ∧
    stage7.stop = stage11.start ∧
    stage11.stop = stage13.start := by
  decide

theorem twenty_five_is_both_an_inherited_repeat_and_a_sieve_frontier :
    pedigree25.value = pedigree25.founder ^ pedigree25.exponent ∧
    pedigree25.value = stage5.start := by
  decide

theorem measured_sieve_frontiers_lie_on_the_positive_return_branch :
    [state25, state49, state121, state169].map
        (fun state => state.orientation) =
      [.positive, .positive, .positive, .positive] := by
  rfl

/-!
The following constants are finite measured certificates, not arithmetic
theorems. `test_prime_pedigree_profiles.R` freezes a translation-, rotation-
and scale-normalized local loop profile before exposing factorization labels.
The founder is recognized only when it ranks first among all earlier primitive
candidates. The recorded ranks bind the present observation map's outcome.
-/

structure FounderRankCertificate where
  candidate : Nat
  founder : Nat
  rank : Nat
  eligibleFounders : Nat
  deriving DecidableEq, Repr

def measuredFounderRanks : List FounderRankCertificate :=
  [⟨25, 5, 7, 7⟩,
   ⟨49, 7, 12, 13⟩,
   ⟨121, 11, 26, 28⟩,
   ⟨125, 5, 28, 28⟩,
   ⟨169, 13, 34, 37⟩]

def FounderRankCertificate.wellFormed
    (certificate : FounderRankCertificate) : Prop :=
  1 ≤ certificate.rank ∧ certificate.rank ≤ certificate.eligibleFounders

def FounderRankCertificate.recognizesFounder
    (certificate : FounderRankCertificate) : Prop :=
  certificate.rank = 1

theorem measured_founder_ranks_are_well_formed :
    ∀ certificate ∈ measuredFounderRanks, certificate.wellFormed := by
  simp [measuredFounderRanks, FounderRankCertificate.wellFormed]

theorem normalized_local_profiles_do_not_recognize_tested_founders :
    ∀ certificate ∈ measuredFounderRanks,
      ¬ certificate.recognizesFounder := by
  simp [measuredFounderRanks, FounderRankCertificate.recognizesFounder]

/-- Recorded ranks for the composed held-out route from candidate `5` at
crossing two to candidate `25` at crossing nine. -/
def route25SkillRank : Nat := 4
def route25CompositionRank : Nat := 8
def route25CandidateRoutes : Nat := 8

def route25RecognizesFounder : Prop :=
  route25SkillRank = 1 ∧ route25CompositionRank = 1

theorem route_5_to_25_is_predictive_but_not_founder_specific :
    route25SkillRank ≤ route25CandidateRoutes ∧
    route25CompositionRank ≤ route25CandidateRoutes ∧
    ¬ route25RecognizesFounder := by
  simp [route25SkillRank, route25CompositionRank,
    route25CandidateRoutes, route25RecognizesFounder]

/-!
The source-only frontier score compares each normalized return profile with
the preceding profile on the same orientation branch. Candidate 25 is the
strongest positive-branch change, while the later founder squares do not share
one uniformly top-ranked profile event.
-/

def measuredFrontierNoveltyRanks : List Nat := [1, 13, 26, 12]

theorem twenty_five_is_the_top_ranked_measured_shape_frontier :
    measuredFrontierNoveltyRanks.head? = some 1 := by
  rfl

theorem later_sieve_frontiers_do_not_repeat_one_top_ranked_shape_rule :
    measuredFrontierNoveltyRanks ≠ [1, 1, 1, 1] := by
  decide

end Riemann

