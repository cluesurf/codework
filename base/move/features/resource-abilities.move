module demo::resource_abilities {
    // Only `store`: cannot be copied or silently dropped, enforcing asset conservation.
    public struct Coin has store {
        value: u64,
    }

    public fun mint(value: u64): Coin {
        Coin { value }
    }

    public fun merge_coins(a: Coin, b: Coin): Coin {
        let Coin { value: va } = a;
        let Coin { value: vb } = b;
        Coin { value: va + vb }
    }

    public fun burn(coin: Coin): u64 {
        let Coin { value } = coin;
        value
    }

    #[test]
    fun test_resource_abilities() {
        let combined = merge_coins(mint(10), mint(25));
        // Leaving `combined` unconsumed fails compilation (missing `drop` ability).
        assert!(burn(combined) == 35, 0);
    }
}
