local scores = {
  ada: 95,
  lin: 88,
  sam: 91,
};

local updatedScores = scores + {
  lin: 92,
};

{
  lin: updatedScores['lin'],   // 92
  ada: updatedScores['ada'],   // 95
}
