package demo {
    public class ScopeDemo {
        public static function pickLabel(flag:Boolean):String {
            if (flag) {
                var label:String = "enabled";
            } else {
                label = "disabled";
            }
            return label;
        }
    }
}
