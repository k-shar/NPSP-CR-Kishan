public with sharing class CR_EmptyMethodProbe2 {

    public void onBeforeInsert(List<Account> accounts) {
    }

    public void onAfterUpdate(List<Account> accounts, Map<Id, Account> oldMap) {

    }

    private void unusedHelper(String unusedParam) {
        Integer unusedCounter = 0;
    }
}
