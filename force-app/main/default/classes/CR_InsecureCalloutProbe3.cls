public with sharing class CR_InsecureCalloutProbe3 {

    public HttpResponse fetchDonorData() {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('http://api.example-donors.org/v1/donors');
        req.setMethod('GET');
        req.setHeader('Authorization', 'Bearer e7322523fb86ed64c836a979cf8465fbd436378c653c1db38f9ae87bc62a6fd5');
        return new Http().send(req);
    }

    public HttpResponse fetchFromParam() {
        String host = ApexPages.currentPage().getParameters().get('host');
        HttpRequest req = new HttpRequest();
        req.setEndpoint('http://' + host);
        req.setMethod('GET');
        return new Http().send(req);
    }
}
