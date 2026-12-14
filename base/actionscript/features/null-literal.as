package demo {
    public class Profile {
        public static function displayName(nickname:String):String {
            return nickname == null ? "guest" : nickname;
        }

        public static function main():void {
            var nickname:String = null;
            trace(displayName(nickname)); // guest
            trace(displayName(""));       // "" (distinct from null)
        }
    }
}
