public with sharing class CR_ComplexityProbe_Heavy50 {

    public String classifyDonor(Decimal amount, Integer giftCount, Boolean isRecurring, String region, Account household, Contact primaryContact) {
        if (amount != null) {
            if (amount > 10000) {
                if (giftCount > 5) {
                    if (isRecurring) {
                        return 'Platinum';
                    } else {
                        return 'Gold';
                    }
                } else {
                    return 'Silver';
                }
            } else {
                if (region == 'EU') {
                    if (giftCount > 2) {
                        return 'Bronze';
                    }
                }
            }
        }
        return 'Standard';
    }
}
