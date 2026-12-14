def firstOrDefault[of T](items as (T), fallback as T) as T:
    if items.Length > 0:
        return items[0]
    return fallback

print(firstOrDefault[of int]((10, 20), 0))                  # 10
print(firstOrDefault[of string](array(string, 0), "none"))  # none
