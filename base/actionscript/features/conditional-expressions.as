package demo {
    public class Weather {
        public static function classify(temp:int):String {
            const tier:String = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");
            return tier;
        }
    }
}
