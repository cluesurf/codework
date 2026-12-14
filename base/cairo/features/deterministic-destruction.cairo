use core::dict::{Felt252Dict, Felt252DictTrait};

struct ScopeGuard {
    label: felt252,
    entries: Felt252Dict<felt252>,
}

impl ScopeGuardDestruct of Destruct<ScopeGuard> {
    fn destruct(self: ScopeGuard) nopanic {
        let ScopeGuard { label, mut entries } = self;
        entries.insert('dropped', label);
        entries.squash();
    }
}

fn main() {
    let _outer = ScopeGuard { label: 'drop:outer', entries: Default::default() };
    {
        let _inner = ScopeGuard { label: 'drop:inner', entries: Default::default() };
        // `_inner.destruct()` runs immediately at inner block exit before `_outer`.
    }
    // `_outer.destruct()` runs immediately when `main` returns (LIFO order).
}
