Type UserProfile
    Field nickname$
End Type

Function DisplayName$(profile.UserProfile)
    If profile = Null Then Return "guest"
    Return profile\nickname$
End Function

Local emptyUser.UserProfile = Null
Print DisplayName$(emptyUser) ; guest
