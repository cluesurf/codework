package demo {
    public class Versions {
        public static function main():void {
            var semver:RegExp = /^\d+\.\d+\.\d+$/;
            trace(semver.test("1.4.2")); // true
            trace(semver.test("v1.4"));  // false
        }
    }
}
