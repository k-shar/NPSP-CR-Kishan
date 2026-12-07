public with sharing class CR_SoqlInjectionProbe5 {

    public String searchTerm { get; set; }

    public List<Account> search() {
        String name = ApexPages.currentPage().getParameters().get('name');
        String query = 'SELECT Id, Name FROM Account WHERE Name = \'' + name + '\'';
        return Database.query(query);
    }

    public List<Contact> searchContacts() {
        return Database.query('SELECT Id FROM Contact WHERE LastName LIKE \'%' + searchTerm + '%\'');
    }
}
