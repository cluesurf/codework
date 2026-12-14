; BlitzBasic suffix sigils: % integer, # float, $ string
Local count% = 2
Dim scores%(1)
scores%(0) = 10 : scores%(1) = 20
Local metaActive% = 1
Local scoreLen% = 2
Local label$ = "active"
Local total% = count% + scoreLen%
Print label$ + ": " + Str$(total%) ; active: 4
