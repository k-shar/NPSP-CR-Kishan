@isTest(SeeAllData=true)
private class CR_TestQualityProbe_Heavy50 {

    static testMethod void testDonationCreation() {
        Account acc = new Account(Name = 'Probe Household');
        insert acc;
        Opportunity opp = new Opportunity(Name = 'Gift', AccountId = acc.Id, StageName = 'Prospecting', CloseDate = Date.today(), Amount = 50);
        insert opp;
        System.assert(opp.Id != null);
    }

    @isTest
    static void testNoAssertions() {
        Contact c = new Contact(LastName = 'Probe');
        insert c;
    }
}
