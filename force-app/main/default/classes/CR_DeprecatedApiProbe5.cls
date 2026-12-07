public with sharing class CR_DeprecatedApiProbe5 {

    public String getDonationPageUrl() {
        return URL.getSalesforceBaseUrl().toExternalForm() + '/apex/Donate';
    }

    public String getReceiptUrl(Id oppId) {
        return System.URL.getSalesforceBaseUrl().toExternalForm() + '/' + oppId;
    }

    public List<Contact> getAllContacts() {
        return [SELECT Id, Name, Email FROM Contact];
    }
}
