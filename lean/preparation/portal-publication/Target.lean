import Mathlib

open scoped ComplexOrder MatrixOrder Matrix.Norms.Frobenius

abbrev RajaeiQubitMatrix := Matrix (Fin 2) (Fin 2) ℂ

noncomputable def rajaeiQubitFidelity (R P Q : RajaeiQubitMatrix) : ℂ :=
  Matrix.trace (CFC.sqrt (CFC.sqrt R * P * CFC.sqrt R) * R⁻¹ *
    CFC.sqrt (CFC.sqrt R * Q * CFC.sqrt R))

noncomputable def rajaeiQubitBures (R P Q : RajaeiQubitMatrix) : ℝ :=
  (Matrix.trace (P + Q)).re - 2 * (rajaeiQubitFidelity R P Q).re

open scoped CStarAlgebra

noncomputable def rajaeiQubitAction
    (map : CompletelyPositiveMap (CStarMatrix (Fin 2) (Fin 2) ℂ)
      (CStarMatrix (Fin 2) (Fin 2) ℂ)) (M : RajaeiQubitMatrix) : RajaeiQubitMatrix :=
  CStarMatrix.ofMatrix.symm (map (CStarMatrix.ofMatrix M))

def wishpool_target_prop : Prop :=
  ∀ (P Q R : RajaeiQubitMatrix)
    (map : CompletelyPositiveMap (CStarMatrix (Fin 2) (Fin 2) ℂ)
      (CStarMatrix (Fin 2) (Fin 2) ℂ)),
    (∀ M : CStarMatrix (Fin 2) (Fin 2) ℂ, Matrix.trace (map M) = Matrix.trace M) →
    P.PosSemidef → Q.PosSemidef → Matrix.trace P = 1 → Matrix.trace Q = 1 →
    R.PosDef → Matrix.trace R = 1 → (rajaeiQubitAction map R).PosDef →
    rajaeiQubitBures (rajaeiQubitAction map R) (rajaeiQubitAction map P)
      (rajaeiQubitAction map Q) ≤ rajaeiQubitBures R P Q
