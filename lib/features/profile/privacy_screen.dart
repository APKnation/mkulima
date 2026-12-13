import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';

/// Plain-language description of how this build handles data.
///
/// Replace with the reviewed privacy policy before public release.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  static const _sections = [
    (
      'Toleo la majaribio',
      'Huu si bado sera rasmi ya faragha. Sera kamili itawekwa kabla ya '
          'programu kutolewa kwa umma.'
    ),
    (
      'Taarifa unazoingiza',
      'Bidhaa, ujumbe na kumbukumbu za shamba zinahifadhiwa kwa muda wakati '
          'programu imefunguliwa. Zinapotea ukiifunga kabisa.'
    ),
    (
      'Kushiriki taarifa',
      'Toleo hili halitumi taarifa zako kwa seva yoyote.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Faragha')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.page),
        children: [
          for (final (title, body) in _sections) ...[
            Text(title, style: AppText.h3),
            const SizedBox(height: AppSpacing.xs),
            Text(body, style: AppText.body),
            const SizedBox(height: AppSpacing.xl),
          ],
        ],
      ),
    );
  }
}
