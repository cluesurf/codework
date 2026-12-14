from pathlib import Path
import boa
import pytest

CONTRACT_PATH = Path(__file__).parent / "code.vy"


def test_release_and_terminal_invariants():
    buyer = boa.env.generate_address("buyer")
    seller = boa.env.generate_address("seller")
    arbiter = boa.env.generate_address("arbiter")
    stranger = boa.env.generate_address("stranger")

    escrow = boa.load(str(CONTRACT_PATH), buyer, seller, arbiter, 500)
    assert escrow.state() == 0

    with boa.env.prank(stranger):
        with pytest.raises(boa.BoaError):
            escrow.fund(500)

    with boa.env.prank(buyer):
        escrow.fund(500)
    assert escrow.state() == 1

    with boa.env.prank(buyer):
        escrow.release()
    assert escrow.state() == 2

    with boa.env.prank(arbiter):
        with pytest.raises(boa.BoaError):
            escrow.refund()
