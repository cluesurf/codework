fn main() {
    let values = [10_i32, 20, 30, 40];
    let base_pointer = values.as_ptr();
    unsafe {
        let third_element = *base_pointer.add(2);
        let element_offset = base_pointer.add(3).offset_from(base_pointer);
        assert_eq!(third_element, 30);
        assert_eq!(element_offset, 3);
        println!("third={third_element} offset={element_offset}");
    }
}
