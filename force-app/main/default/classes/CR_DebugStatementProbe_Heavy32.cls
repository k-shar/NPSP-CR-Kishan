public class CR_DebugStatementProbe_Heavy32 {

    public void processGifts(List<Opportunity> gifts) {
        System.debug('Processing gifts: ' + gifts);
        for (Opportunity gift : gifts) {
            System.debug(LoggingLevel.INFO, 'Gift amount ' + gift.Amount);
            gift.Description = 'Processed';
        }
        System.debug('Done');
    }
}
