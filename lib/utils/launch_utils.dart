import 'package:url_launcher/url_launcher.dart';

Future<void> launchExternalUrl(String url) async {
  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception('Could not launch $url');
  }
}

Future<void> launchEmail(String email, {String? subject, String? body}) async {
  final query = <String, String>{};
  if (subject != null && subject.isNotEmpty) query['subject'] = subject;
  if (body != null && body.isNotEmpty) query['body'] = body;
  final uri = Uri(
    scheme: 'mailto',
    path: email,
    queryParameters: query.isEmpty ? null : query,
  );
  await launchUrl(uri);
}

Future<void> launchPhone(String phone) async {
  await launchUrl(Uri(scheme: 'tel', path: phone));
}
