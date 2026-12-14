package demo {
    public class Roles {
        public static function permissions(role:String):Array {
            var perms:Array = [];
            switch (role) {
                case "admin":
                    perms.push("delete");
                case "editor":
                    perms.push("write");
                case "viewer":
                    perms.push("read");
                    break;
            }
            return perms;
        }
    }
}
