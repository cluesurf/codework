// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract Animal {
    function sound() public pure virtual returns (string memory) {
        return "generic";
    }
}

contract Dog is Animal {
    function sound() public pure override returns (string memory) {
        return "woof";
    }
}

contract Cat is Animal {
    function sound() public pure override returns (string memory) {
        return "meow";
    }
}

contract Chorus {
    function collectSounds() external returns (string[2] memory sounds) {
        Animal[2] memory pets = [Animal(new Dog()), Animal(new Cat())];
        for (uint256 i = 0; i < pets.length; i++) {
            sounds[i] = pets[i].sound();
        }
    }
}
