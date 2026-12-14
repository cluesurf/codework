to-report apply-twice [ fn value ]
  report (runresult fn (runresult fn value))
end

to-report demo-apply-twice
  report apply-twice [ x -> x + 3 ] 4
end
