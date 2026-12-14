class Rectangle
    width = 0
    height = 0
    area = 0
    func init(w, h)
        if w <= 0 or h <= 0
            raise("dimensions must be positive")
        ok
        width = w
        height = h
        area = w * h

rect = new Rectangle(3, 6)
see rect.area + nl
try
    bad = new Rectangle(-1, 4)
catch
    see cCatchError + nl
done
