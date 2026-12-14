' Toggle module-wide default lower bound with Option Base 0 or Option Base 1.
Option Base 1
Option Explicit

Public Function FirstElement() As Long
    Dim values(3) As Long
    values(1) = 10: values(2) = 20: values(3) = 30
    FirstElement = values(1) ' 10 under Option Base 1 (20 under Option Base 0)
End Function
