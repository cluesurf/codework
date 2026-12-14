#[starknet::contract]
mod ScoreBoard {
    use starknet::storage::{Map, StorageMapReadAccess, StorageMapWriteAccess};

    #[storage]
    struct Storage {
        scores: Map<u32, u32>,
    }

    #[external(v0)]
    fn update_persistent(ref self: ContractState) {
        // Writes directly to persistent on-chain contract storage.
        self.scores.write(0, 99);
    }

    #[external(v0)]
    fn preview_copy(self: @ContractState, calldata_input: Span<u32>) -> u32 {
        // Reads read-only calldata and modifies only a temporary memory copy.
        let base = if calldata_input.len() > 0 { *calldata_input.at(0) } else { self.scores.read(0) };
        let mut scores_copy = base;
        scores_copy = 50;
        scores_copy
    }
}
