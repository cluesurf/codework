Local isReady% = True
Local hasError% = False
Local canProceed% = isReady% And (Not hasError%)
Local blocked% = (Not isReady%) Or hasError%
Print canProceed% ; 1 (True)
Print blocked%    ; 0 (False)
