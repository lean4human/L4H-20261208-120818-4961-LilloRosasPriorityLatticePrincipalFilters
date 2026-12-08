-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Combinatorics.PriorityLattice.PrincipalFilters

open D5.S3.Combinatorics.PriorityLattice.PrincipalFilters

private def lilloRosasForestOrderIso (n : ℕ) :
    LilloRosasPriorityForest n ≃o PriorityForest n where
  toFun forest := ⟨forest.parent, forest.increasing, forest.intervals⟩
  invFun forest := ⟨forest.parent, forest.increasing, forest.intervals⟩
  left_inv := by intro forest; cases forest; rfl
  right_inv := by intro forest; cases forest; rfl
  map_rel_iff' := by intro first second; rfl

private def lilloRosasPiOrderIso (n : ℕ) : LilloRosasPi n ≃o Pi n :=
  (lilloRosasForestOrderIso n).withTopCongr

private def lilloRosasFilterOrderIso (n : ℕ) (P : LilloRosasPi n) :
    Set.Ici P ≃o Set.Ici (lilloRosasPiOrderIso n P) where
  toEquiv := Equiv.subtypeEquiv (lilloRosasPiOrderIso n).toEquiv
    (fun Q => (lilloRosasPiOrderIso n).le_iff_le.symm)
  map_rel_iff' := by intro first second; exact (lilloRosasPiOrderIso n).le_iff_le

private theorem lilloRosasQualification (n : ℕ) (P : LilloRosasPi n) :
    (∃ m : ℕ, m ≤ n ∧ Nonempty (Set.Ici P ≃o LilloRosasPi m)) ↔
    (∃ m : ℕ, m ≤ n ∧ Nonempty (Set.Ici (lilloRosasPiOrderIso n P) ≃o Pi m)) := by
  constructor
  · rintro ⟨m, bound, ⟨e⟩⟩
    exact ⟨m, bound, ⟨((lilloRosasFilterOrderIso n P).symm.trans e).trans
      (lilloRosasPiOrderIso m)⟩⟩
  · rintro ⟨m, bound, ⟨e⟩⟩
    exact ⟨m, bound, ⟨((lilloRosasFilterOrderIso n P).trans e).trans
      (lilloRosasPiOrderIso m).symm⟩⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro n positive
  have countEquality : lilloRosasTheta n = theta n :=
    Nat.card_congr (Equiv.subtypeEquiv (lilloRosasPiOrderIso n).toEquiv
      (lilloRosasQualification n))
  rw [countEquality]
  exact result n positive
