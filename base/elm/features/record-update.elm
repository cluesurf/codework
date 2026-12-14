module RecordUpdate exposing (Profile, original, promoted, sample)


type alias Profile =
    { name : String
    , role : String
    , active : Bool
    }


original : Profile
original =
    { name = "Ada"
    , role = "member"
    , active = True
    }


promoted : Profile
promoted =
    { original | role = "admin" }


sample : ( Profile, String )
sample =
    ( promoted, original.role )
