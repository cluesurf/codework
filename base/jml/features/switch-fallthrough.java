import java.util.ArrayList;
import java.util.List;

class SwitchFallthrough {
    //@ requires role != null;
    //@ ensures \result != null;
    static List<String> permissions(String role) {
        List<String> granted = new ArrayList<>();
        switch (role) {
            case "admin":
                granted.add("delete");
            case "editor":
                granted.add("write");
            case "viewer":
                granted.add("read");
                break;
            default:
                break;
        }
        return granted;
    }

    public static void main(String[] args) {
        System.out.println(permissions("admin"));
        System.out.println(permissions("viewer"));
    }
}
