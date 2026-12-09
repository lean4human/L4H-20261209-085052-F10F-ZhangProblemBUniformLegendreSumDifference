-- trureturing-ref: 52ccbb72a736f62292051cb520fd24eae18eba23
import Target
import D5.S3.ArithSums.ZhangCharacterSumDifferenceInfinitude

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨c, _hc, hpairs⟩ := D5.S3.ArithSums.ZhangCharacterSumDifferenceInfinitude.result
  refine ⟨c, ?_⟩
  simpa only [ZhangQuestionB.fundamentallyDifferent, ZhangQuestionB.characterSum,
    D5.S3.ArithSums.ZhangCharacterSumDifferenceRefutation.FundamentallyDifferent,
    D5.S3.ArithSums.ZhangCharacterSumDifferenceRefutation.characterSum] using hpairs
