open util/boolean

pred checkFlags {
  let isReady = True, hasError = False {
    isTrue[And[isReady, Not[hasError]]]
    isFalse[Or[Not[isReady], hasError]]
  }
}

run checkFlags for 2
