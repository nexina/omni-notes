import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

bool isMobileLayout(double width) =>
    Platform.isAndroid || Platform.isIOS || width < 600;

Future<void> openWebsite() => launchUrl(Uri.parse('https://omni.nexina.io/'));

/// Opens one of the project links, whose addresses are kept online.
Future<void> openProjectLink(String name) async {
  final response = await http.get(
    Uri.parse(
      'https://rakibul-portfolio-e0a03-default-rtdb.firebaseio.com/url.json',
    ),
  );
  if (response.statusCode != 200) return;
  final url = (jsonDecode(response.body) as Map)[name] as String?;
  if (url != null) await launchUrl(Uri.parse(url));
}
