import 'package:file_selector/file_selector.dart';

/// Returns the chosen image's path, or null if the picker was cancelled.
Future<String?> pickImagePath() async {
  const images = XTypeGroup(
    label: 'Images',
    extensions: ['jpg', 'jpeg', 'png'],
    mimeTypes: ['image/jpeg', 'image/png'],
    uniformTypeIdentifiers: ['public.jpeg', 'public.png'],
  );
  final file = await openFile(acceptedTypeGroups: [images]);
  return file?.path;
}
