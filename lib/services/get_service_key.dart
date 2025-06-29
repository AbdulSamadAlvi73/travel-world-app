import 'package:googleapis_auth/googleapis_auth.dart';
import 'package:http/http.dart';
import 'package:googleapis_auth/auth_io.dart';

class GetServerKey{
  static Future<String> getServerKeyToken() async{
    final scopes = [
      'https://www.googleapis.com/auth/userinfo.email',
      'https://www.googleapis.com/auth/firebase.database',
      'https://www.googleapis.com/auth/firebase.messaging',
    ];
    final client= await clientViaServiceAccount(ServiceAccountCredentials.fromJson(
        {
          "type": "service_account",
          "project_id": "YOUR_FIREBASE_PROJECT_ID",
          "private_key_id": "YOUR_PRIVATE_KEY_ID",
          "private_key": "YOUR_PRIVATE_KEY",
          "client_email": "YOUR_SERVICE_ACCOUNT_EMAIL",
          "client_id": "YOUR_CLIENT_ID",
          "auth_uri": "https://accounts.google.com/o/oauth2/auth",
          "token_uri": "https://oauth2.googleapis.com/token",
          "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
          "client_x509_cert_url": "YOUR_CLIENT_CERT_URL",
          "universe_domain": "googleapis.com"
        }
    ), scopes);
    final accessserverkey=client.credentials.accessToken.data;
    print("server key is $accessserverkey now end the key");
    return accessserverkey;
  }
}