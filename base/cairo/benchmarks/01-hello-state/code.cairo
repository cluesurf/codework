#[derive(Copy, Drop, PartialEq)]
pub struct HelloState {
    pub greeting: felt252,
    pub version: u32,
}

pub fn init_state() -> HelloState {
    HelloState {
        greeting: 'Hello, world!',
        version: 1_u32,
    }
}

pub fn get_greeting(state: @HelloState) -> felt252 {
    *state.greeting
}

pub fn get_version(state: @HelloState) -> u32 {
    *state.version
}
