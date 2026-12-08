-- trureturing-ref: ae730907a652f2aa2eabd563a82c9a38e038b9d3
import Target
import D5.S3.Combinatorics.Graph.Chromatic.EaglesStar

open D5.S3.Combinatorics.Graph.Chromatic.EaglesStar

theorem wishpool_solution : wishpool_target_prop := by
  intro V _ G l hl
  refine ⟨starPowerCoeff G l, ?_, ?_⟩
  · exact starPowerCoeff_expansion G l
  · exact eagles_conjecture79 V G l hl
