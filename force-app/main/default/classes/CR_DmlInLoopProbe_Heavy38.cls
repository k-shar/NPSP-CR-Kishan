public class CR_DmlInLoopProbe_Heavy38 {

    public static void closeOpportunities(List<Id> accountIds) {
        for (Id accountId : accountIds) {
            List<Opportunity> opps = [SELECT Id, StageName FROM Opportunity WHERE AccountId = :accountId];
            for (Opportunity opp : opps) {
                opp.StageName = 'Closed Won';
                update opp;
            }
        }
    }

    public static void createTasks(List<Contact> contacts) {
        for (Contact c : contacts) {
            Task t = new Task(WhoId = c.Id, Subject = 'Follow up');
            insert t;
        }
    }
}
