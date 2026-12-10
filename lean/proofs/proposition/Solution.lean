-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.GeneralizedFidelity

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  refine D5.S3.Quantum.GeneralizedFidelity.result ?_
  unfold D5.S3.Quantum.GeneralizedFidelity.claim
  intro P Q R channel hP hQ htrP htrQ hR htrR hOut
  exact h P Q R channel.toCompletelyPositiveMap channel.trace_preserving
    hP hQ htrP htrQ hR htrR hOut
