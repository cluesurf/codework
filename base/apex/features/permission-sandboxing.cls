public with sharing class SandboxDemo {
    public static String fetchAllowedAndBlocked() {
        // Record read enforces sharing and field-level permissions in user mode
        List<Config__c> rows = [SELECT Value__c FROM Config__c WITH USER_MODE LIMIT 1];
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://example.com');
        req.setMethod('GET');
        // Throws CalloutException unless example.com is allowed in Remote Site Settings
        new Http().send(req);
        return rows.isEmpty() ? '' : rows[0].Value__c;
    }
}
