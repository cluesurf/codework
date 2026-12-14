var tailPair = Fn.new { |items| [items[-1], items[-2]] }
System.print(tailPair.call([10, 20, 30, 40, 50]))
