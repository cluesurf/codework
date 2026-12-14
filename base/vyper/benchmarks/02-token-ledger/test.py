from pathlib import Path
import boa
import pytest

CONTRACT_PATH = Path(__file__).parent / "code.vy"


def test_mint_and_transfer_conserve_supply():
    owner = boa.env.generate_address("owner")
    alice = boa.env.generate_address("alice")
    bob = boa.env.generate_address("bob")

    with boa.env.prank(owner):
        ledger = boa.load(str(CONTRACT_PATH))
        ledger.mint(alice, 1000)

    assert ledger.balance_of(alice) == 1000
    assert ledger.total_supply() == 1000

    with boa.env.prank(alice):
        assert ledger.transfer(bob, 350) is True

    assert ledger.balance_of(alice) == 650
    assert ledger.balance_of(bob) == 350
    assert ledger.total_supply() == 1000

    with boa.env.prank(alice):
        with pytest.raises(boa.BoaError):
            ledger.transfer(bob, 651)
