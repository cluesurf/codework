contract ScoreBoard {
    scores: map<Int, Int>;

    receive("update") {
        self.scores.set(0, 99);
    }

    get fun previewCopy(input: Int): Int {
        let scoresCopy: map<Int, Int> = self.scores;
        scoresCopy.set(0, 50 + input);
        return scoresCopy.get(0)!!;
    }
}
