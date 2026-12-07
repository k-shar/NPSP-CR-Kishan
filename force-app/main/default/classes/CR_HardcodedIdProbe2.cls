public class CR_HardcodedIdProbe2 {

    public static final String DONATION_RECORD_TYPE_ID = '012580000006HN1AAM';

    public Boolean isMajorDonor(Account acc) {
        return acc.OwnerId == '00558000001Yt2vAAC';
    }

    public List<Opportunity> getDonations() {
        return [SELECT Id, Amount FROM Opportunity WHERE RecordTypeId = '012580000006HN1AAM' LIMIT 100];
    }
}
