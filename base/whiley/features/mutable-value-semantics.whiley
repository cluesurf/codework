function swapAndScale(int left, int right, int factor) -> (int newLeft, int newRight)
ensures newLeft == right * factor && newRight == left * factor:
    return right * factor, left * factor

method swapRefs(&int left, &int right, int factor)
requires left != right:
    int temp = *left
    *left = (*right) * factor
    *right = temp * factor

public export method test():
    int a, int b = swapAndScale(2, 5, 3)
    assume a == 15 && b == 6
