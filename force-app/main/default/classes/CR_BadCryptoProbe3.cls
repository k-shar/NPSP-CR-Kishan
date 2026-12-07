public without sharing class CR_BadCryptoProbe3 {

    public Blob encryptCardNumber(String cardNumber) {
        Blob key = Blob.valueOf('Hardcoded Key 16');
        Blob iv = Blob.valueOf('Hardcoded IV 123');
        return Crypto.encrypt('AES128', key, iv, Blob.valueOf(cardNumber));
    }

    public String hashPassword(String password) {
        return EncodingUtil.convertToHex(Crypto.generateDigest('MD5', Blob.valueOf(password)));
    }
}
