import Mathlib.Computability.TuringMachine.Tape
import Mathlib.Data.Set.Basic

/-!
The deterministic Turing machine and NP verifier definitions are reused from the
Lean4Human P versus NP target L4H-20261212-163838-DACD-PolynomialTimeDecisionEqualsVerification,
admitted at revision 8f3302f093ea876f4b70b9218a816e3d0231733b.

Sanjeev Arora and Boaz Barak, Computational Complexity: A Modern Approach,
January 2007 web draft, §2.6.1, printed pp. 56–57, PDF pp. 72–73.
The direction matches ComplexityTheory.NP_ne_coNP by the Formal Conjectures Authors
at 9bc65daced6ad17f08f3fada894af359ce75c38b.
-/

/-- One deterministic tape step. Accepting and rejecting configurations stay fixed. -/
def cookStep {symbolCount stateCount : ℕ} (accept reject : Fin stateCount)
    (transition : Fin stateCount → Option (Fin symbolCount) →
      Fin stateCount × Option (Fin symbolCount) × Turing.Dir)
    (config : Fin stateCount × Turing.Tape (Option (Fin symbolCount))) :
    Fin stateCount × Turing.Tape (Option (Fin symbolCount)) :=
  if config.1 = accept ∨ config.1 = reject then
    config
  else
    let (nextState, symbol, direction) := transition config.1 config.2.head
    (nextState, Turing.Tape.move direction (Turing.Tape.write symbol config.2))

/-- Cook's deterministic polynomial-time deciders with a single two-way tape. -/
def cookHasPolynomialTimeDecider {α : Type} (L : Set (List α)) : Prop :=
  ∃ (symbolCount stateCount : ℕ) (encode : α → Fin symbolCount)
    (start accept reject : Fin stateCount),
    Function.Injective encode ∧ start ≠ accept ∧ start ≠ reject ∧ accept ≠ reject ∧
      ∃ (transition : Fin stateCount → Option (Fin symbolCount) →
          Fin stateCount × Option (Fin symbolCount) × Turing.Dir)
        (k : ℕ),
        ∀ input : List α,
          let initial : Fin stateCount × Turing.Tape (Option (Fin symbolCount)) :=
            (start, Turing.Tape.mk₁ (input.map fun symbol => some (encode symbol)))
          let final :=
            Nat.rec
              (motive := fun _ => Fin stateCount × Turing.Tape (Option (Fin symbolCount)))
              initial (fun _ config => cookStep accept reject transition config)
              (input.length ^ k + k)
          (final.1 = accept ∨ final.1 = reject) ∧ (final.1 = accept ↔ input ∈ L)

/-- The checking language contains exactly the marked encodings of pairs in the relation. -/
def cookCheckingLanguage (R : Set (List Bool × List Bool)) :
    Set (List (Option Bool)) :=
  {s | ∃ input certificate : List Bool,
    s = input.map some ++ [none] ++ certificate.map some ∧ (input, certificate) ∈ R}

/-- Binary languages with a deterministic polynomial-time checking relation
and polynomially bounded binary certificates. -/
def cookNP : Set (Set (List Bool)) :=
  {L | ∃ (R : Set (List Bool × List Bool)) (k : ℕ),
    cookHasPolynomialTimeDecider (cookCheckingLanguage R) ∧
      ∀ input : List Bool, input ∈ L ↔
        ∃ certificate : List Bool, certificate.length ≤ input.length ^ k ∧
          (input, certificate) ∈ R}

/-- Binary languages whose complements are in Cook's verifier class. -/
def cookCoNP : Set (Set (List Bool)) :=
  {L | Lᶜ ∈ cookNP}

/-- The conjectured separation of NP and coNP. -/
def wishpool_target_prop : Prop :=
  cookNP ≠ cookCoNP
