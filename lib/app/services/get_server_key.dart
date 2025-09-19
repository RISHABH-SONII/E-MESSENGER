import 'package:get/get_connect/http/src/http/interface/request_base.dart';
import 'package:googleapis_auth/auth_io.dart';

class GetServerKey {
  Future<String> getServerKeyToken() async{
    final scopes = ['https://www.googleapis.com/auth/userinfo.email',
    'https://www.googleapis.com/auth/userinfo.email',
    'https://www.googleapis.com/auth/userinfo.email',   ];
    final client = await clientViaServiceAccount(ServiceAccountCredentials.fromJson({
      "type": "service_account",
      "project_id": "agrawal-9b647",
      "private_key_id": "ad152bcfc08c976228abf6e48fb21cc78e97c705",
      "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCFGVSxv9E9Rhul\nr4sv/T1qzKvWfpz3KFALdgb+rlyDSiPIwolOBzO/NEa2m55ufn9NYPyCigUI7b5e\nXefFZVcIasv2kddmT8Np1uRtYrDyQXWI4Fxf0g6uKXNLSp03aabMOgOg2kM9qF7z\neGJCI+KQvoUOdVAPXHRN9V5CzrEGSW21Ryz/k4L3xdNDfXtRK5Hk9guJk2ojK9bI\n7l7kbDqDv4AxPG8OYh9lnYCjdKFXox8z+QirgX3lfOX8NSbMXHXTqnZBMW7Fczaa\neRPFHSTrUlKnr1FKtNPn3naj+CTEp3HngTX17mC0tKWGRJgyaNRyQKQZUhY58SuY\nTeLAetivAgMBAAECggEAAg2wpGnhf0/eHxg5mXY8k+4CsO3Yrng3hGeh8Q27Q8g6\nZiq25R/wJReyf9U2sahtnNhrsK1PKYSh9p12C6p8pzTEuWieB5zVMQvXD+dUEkIs\nKpS+3cAQjkVT6ldJAgWtj8Q+jBYfKEgTnJi5LMb/qa9xKMtMja1LbdXkwrN1yBU0\nH2pQzih0V5eIonjGmco/3QLjZcwIe0x9nPR56WuTnMFlM3gOeVZ4Fop95VwWxEYS\nxeysWONZFMVdaK2E+sIiMqFkwpHstwldlBkOisI4R8hm8ex+f2Mj8g3Keui9goHf\nTOh3cksosCXsO0wTTEpN/x18viWPOy5QdCOk4R26yQKBgQC5p79TRXdUcvMWTHIn\nNnjbsA/tVSfHKlydtmGSXuOIEyX+3M8rfhOTmgJeSH1Vwx1ddwmCxt+TUqXx6tyU\nrFrb80v/Rv6Mmvnmtp+AZ1XnPBnTiBRIgOj+mB70tgaUCwGo4gl3G2PeqfJ6zBMN\nuAprbA0PMFhrviRmNWhRzxJtUwKBgQC3h7VHU1r6okie0ddczsAsc9sgozitA+l1\nFWqq45wvHdIvXKg50COH5Ah1iruC82c2uZsN4BAehVpEKu+SIRCYRKT5im4pL8zX\na56lF2Dt6mHwXRfHGCqxhL7SQA3JRY/w21lc5uXpl2tgji5DPYqGoURA3uuV5HNe\nu0NvAJ+ftQKBgQCgeiCGUTCBvc7jwnaV8J7tfrV1t7rnjHV8Ge8jP4Q71hlswN8O\nwC8Z0fEkIFK+dCaI6OE+urr9NF6eyx2aIZV0NEzHv00+qqNCyy76Jdh6RVgpoaGu\nvkcn8sQnUMRE6XKo0aHO480i5hHkFUyO+jt/eWmcbHSxxSzfcGDY/j32YwKBgQCb\nsa/So18iEnwC58eIvwh+bYauqGkTNadeoV2NPWwo+GZvsW4xJWaPCJ84gAnU7IJa\nBZkJa1ShX8WU4Mu+LviyBEHkRFBx9lATTAQYz711+Ak/7OmYB+NoF1H+cUKAxdd3\nn82up17SDJeWIOgUOOgEkFijo7k9vsE00y5Aw8mmpQKBgEyVgCCyeWUcwX6b7YDw\n9wkbcsVu7nQ/5Dqd7tCPU9aSIePl1vnp655SyqFmqb16Bj9dRLWLV4XjkhGzzu1d\n2YEy3OV4KTioVlJ+nuFF94ONphgEnYFH9nZQadD0Ut5KZnGLAxKMy++CV5J0JKbD\nBGw7iFqUK7TZXwwsNu3ZHbAd\n-----END PRIVATE KEY-----\n",
      "client_email": "firebase-adminsdk-k6a0b@agrawal-9b647.iam.gserviceaccount.com",
      "client_id": "112116234468968826589",
      "auth_uri": "https://accounts.google.com/o/oauth2/auth",
      "token_uri": "https://oauth2.googleapis.com/token",
      "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
      "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-k6a0b%40agrawal-9b647.iam.gserviceaccount.com",
      "universe_domain": "googleapis.com"
    }), scopes);
    final accessServerKey= client.credentials.accessToken.data;
    return accessServerKey;
  }
}