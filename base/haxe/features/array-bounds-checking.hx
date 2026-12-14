class Main {
    static function readAt(nums:Array<Int>, index:Int):Int {
        if (index < 0 || index >= nums.length) {
            throw new haxe.Exception('Index $index out of bounds for length ${nums.length}');
        }
        return nums[index];
    }

    static function main() {
        final nums = [10, 20, 30];
        trace(readAt(nums, 2));
        try {
            trace(readAt(nums, 5));
        } catch (error:haxe.Exception) {
            trace(error.message);
        }
    }
}
