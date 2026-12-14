@IsTest
public class AdderTest {
    static Integer add(Integer a, Integer b) {
        return a + b;
    }

    @IsTest
    static void testAdd() {
        Assert.areEqual(5, add(2, 3));
    }
}
