import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

class EmailService {
  static final SmtpServer _smtpServer = gmail(
    'siddharthyou29@gmail.com',
    'zyjd jvub ksxs igld',
  );

  static Future<void> sendEmergencyEmail({
    required String recipientEmail,
    required String userName,
    required String hospitalName,
    required String hospitalAddress,
    required String query,
  }) async {
    final message = Message()
      ..from = Address('siddharthyou29@gmail.com', 'Medical Assistant')
      ..recipients.add(recipientEmail)
      ..subject = 'URGENT: Family Member Seeking Medical Help'
      ..text =
          '''
URGENT ALERT

Your family member, $userName, is attempting to contact a hospital.

Last Medical Query:
"$query"

Hospital Contacted:
Name: $hospitalName
Address: $hospitalAddress

Please address this issue immediately.
''';

    try {
      final sendReport = await send(message, _smtpServer);
      print('Message sent: ' + sendReport.toString());
    } catch (e) {
      print('Message not sent. \n' + e.toString());
      // In a real app, you might want to rethrow or log this to a service
    }
  }
}
