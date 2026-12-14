"Strict boolean objects true and false respond to not, &&, and ||"
(| parent* = traits oddball.
   demo = (
       | isReady = true. hasError = false. |
       (isReady && [ hasError not ]) && [ (isReady not || [ hasError ]) not ]
   ).
|)
