public with sharing class EmployeeQuery {
    public static List<String> topEngineers() {
        List<String> names = new List<String>();
        for (Employee__c emp : [
            SELECT Name
            FROM Employee__c
            WHERE Department__c = 'Eng'
            ORDER BY Salary__c DESC
        ]) {
            names.add(emp.Name);
        }
        return names;
    }
}
