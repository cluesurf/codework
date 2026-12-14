# Import only Min and Max from stats.ua, leaving Abs out of the current scope.
~ "stats.ua" ~ Min Max

Low ← Min 3 7
High ← Max 3 7

# Calling `Abs ¯3` here fails to compile because Abs was not listed in the import.
⍤ "expected 3" =3 Low
⍤ "expected 7" =7 High
&p [Low High]
