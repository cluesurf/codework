local
   fun {ClassifyScore Score}
      case Score
      of 100 then "perfect"
      [] S andthen S >= 80 andthen S =< 99 then "strong"
      [] S andthen S >= 60 andthen S =< 79 then "passing"
      else "retry"
      end
   end
in
   {System.showInfo {ClassifyScore 100}}
   {System.showInfo {ClassifyScore 88}}
   {System.showInfo {ClassifyScore 65}}
   {System.showInfo {ClassifyScore 42}}
end
