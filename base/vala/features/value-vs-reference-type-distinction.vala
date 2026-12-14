struct PointStruct {
    public int x;
}

class PointClass : Object {
    public int x;

    public PointClass (int x) {
        this.x = x;
    }
}

void main () {
    var original_struct = PointStruct () { x = 1 };
    var copy_struct = original_struct;
    copy_struct.x = 99;

    var original_class = new PointClass (1);
    var copy_class = original_class;
    copy_class.x = 99;

    print ("struct: %d %d\n", original_struct.x, copy_struct.x);
    print ("class: %d %d\n", original_class.x, copy_class.x);
}
