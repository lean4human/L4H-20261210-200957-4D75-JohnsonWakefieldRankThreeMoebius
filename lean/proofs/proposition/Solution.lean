-- trureturing-ref: 161c787350aa4d7e2e4f821b7b52734811bf4428
import Target
import D5.S3.Combinatorics.Matroids.JohnsonWakefieldRankThreeMoebius

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  rcases h with ⟨α, hFinite, M, hRank, hConnected, hNonmodular, J, hJ, hZero⟩
  change D5.S3.Combinatorics.Matroids.JohnsonWakefieldRankThreeMoebius.Connected M at hConnected
  change ¬ D5.S3.Combinatorics.Matroids.JohnsonWakefieldRankThreeMoebius.Modular M at hNonmodular
  change D5.S3.Combinatorics.Matroids.JohnsonWakefieldRankThreeMoebius.IsJFunction M J at hJ
  change (D5.S3.Combinatorics.Matroids.JohnsonWakefieldRankThreeMoebius.MoebiusPoly M J).eval (-1) = 0 at hZero
  exact (@D5.S3.Combinatorics.Matroids.JohnsonWakefieldRankThreeMoebius.result
    α hFinite M hRank hConnected hNonmodular J hJ) hZero
