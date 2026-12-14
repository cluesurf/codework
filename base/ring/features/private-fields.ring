class SecretCounter
    func next()
        count++
        return count
    private
    count = 0

c = new SecretCounter
see c.next() + nl
see c.next() + nl
try
    see c.count + nl
catch
    see "blocked private access" + nl
done
