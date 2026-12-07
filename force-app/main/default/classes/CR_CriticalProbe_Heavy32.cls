public virtual class CR_CriticalProbe_Heavy32 {

    public String streamingEndpoint = 'https://my.salesforce.com/cometd/23.0/';

    public String awsKey = 'AKIALALEMEL33243OLIA';

    private virtual void processRecord(Account acc) {
        acc.Description = 'Processed';
    }

    public PageReference redirectUser() {
        String url = ApexPages.currentPage().getParameters().get('url');
        return new PageReference(url);
    }

    public List<Account> searchAccounts() {
        String name = ApexPages.currentPage().getParameters().get('name');
        return Database.query('SELECT Id, Name FROM Account WHERE Name = \'' + name + '\'');
    }

    public Blob encryptCardNumber(String cardNumber) {
        Blob key = Blob.valueOf('Hardcoded Key 16');
        Blob iv = Blob.valueOf('Hardcoded IV 123');
        return Crypto.encrypt('AES128', key, iv, Blob.valueOf(cardNumber));
    }
}
