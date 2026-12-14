contract ScoreLedger {
  state {
    scores: [u64; 4];
  }

  genesis {
    scores = [10, 20, 30, 40];
  }

  entry updatePersistent()
    writes(scores)
  {
    scores[0] = 99;
  }

  entry previewCopy(calldata_bonus: u64)
    reads(scores)
  {
    let mut scoresCopy: [u64; 4] = scores;
    scoresCopy[0] = 50 + calldata_bonus;
    emit Previewed(scoresCopy[0], scores[0]);
  }

  event Previewed(preview_first: u64, stored_first: u64);
}
