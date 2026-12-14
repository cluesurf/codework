pub const CAPACITY: usize = 8;

#[derive(Clone, Copy)]
pub struct SortedBuffer {
    pub items: [i32; CAPACITY],
    pub length: usize,
}

pub fn is_sorted(buffer: &SortedBuffer) -> bool {
    if buffer.length <= 1 {
        return true;
    }
    let mut index = 0;
    while index + 1 < buffer.length {
        if buffer.items[index] > buffer.items[index + 1] {
            return false;
        }
        index += 1;
    }
    true
}

pub fn contains_value(buffer: &SortedBuffer, value: i32) -> bool {
    let mut index = 0;
    while index < buffer.length {
        if buffer.items[index] == value {
            return true;
        }
        index += 1;
    }
    false
}

pub fn insert_sorted(x: i32, buffer: &SortedBuffer) -> SortedBuffer {
    let mut output = SortedBuffer {
        items: [0; CAPACITY],
        length: buffer.length + 1,
    };

    let mut split = 0;
    while split < buffer.length && buffer.items[split] < x {
        output.items[split] = buffer.items[split];
        split += 1;
    }

    output.items[split] = x;

    let mut index = split;
    while index < buffer.length {
        output.items[index + 1] = buffer.items[index];
        index += 1;
    }

    output
}
