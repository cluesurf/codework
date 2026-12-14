from pathlib import Path
import boa

CONTRACT_PATH = Path(__file__).parent / "code.vy"


def test_initial_greeting():
    contract = boa.load(str(CONTRACT_PATH), "Hello, world!")
    assert contract.get_greeting() == "Hello, world!"
    assert contract.get_version() == 1


def test_deterministic_reads():
    contract = boa.load(str(CONTRACT_PATH), "Hello, state!")
    first = contract.get_greeting()
    second = contract.get_greeting()
    assert first == second == "Hello, state!"
