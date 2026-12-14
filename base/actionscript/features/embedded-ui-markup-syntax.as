package demo {
    public class Views {
        public static function UserBadge(name:String, active:Boolean):XML {
            var status:String = active ? "badge active" : "badge";
            return <div class={status}><span>{name}</span></div>;
        }
    }
}
