# pragma version ^0.4.0

VERSION: constant(uint256) = 1
greeting: String[128]


@deploy
def __init__(initial_greeting: String[128]):
    self.greeting = initial_greeting


@external
@view
def get_greeting() -> String[128]:
    return self.greeting


@external
@pure
def get_version() -> uint256:
    return VERSION
