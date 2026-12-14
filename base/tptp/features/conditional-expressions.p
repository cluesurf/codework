tff(tier_for_type, type, tier_for: $int > $i).
tff(tier_type, type, tier: $i).

% $ite selects a single branch value directly as an expression
tff(tier_for_def, axiom,
    ![Temp: $int]:
      ( tier_for(Temp) =
          $ite($greatereq(Temp, 30), "hot",
            $ite($greatereq(Temp, 15), "mild", "cold")) ) ).

tff(tier_def, axiom, tier = tier_for(22)).
tff(tier_check, conjecture, tier = "mild" ).
