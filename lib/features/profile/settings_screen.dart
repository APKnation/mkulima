import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/ui_helpers.dart';
import '../../core/widgets/mk_button.dart';
import '../../core/widgets/mk_card.dart';
import 'privacy_screen.dart';
import '../../core/widgets/mk_alert.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
<<<<<<< Updated upstream
  bool _priceAlerts = true;
  bool _weatherAlerts = true;
  bool _communityUpdates = false;
  bool _dataSaver = false;
=======
  String _language = 'Kiswahili';

>>>>>>> Stashed changes
  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final languageCode = state.locale.languageCode;
    final language = languageCode == 'en' ? 'English' : 'Kiswahili';
    return Scaffold(
      appBar: AppBar(title: const Text('Mipangilio')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          0,
          AppSpacing.page,
          AppSpacing.xxxl,
        ),
        children: [
<<<<<<< Updated upstream
          _MenuSectionHeader(title: 'Arifa'),
          const SizedBox(height: AppSpacing.sm),
          MkCard(
            shadow: AppShadows.soft,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
              children: [
                SwitchListTile(
                  value: _priceAlerts,
                  onChanged: (value) => setState(() => _priceAlerts = value),
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(
                    Icons.trending_up_rounded,
                    color: AppColors.primary,
                  ),
                  title: Text('Arifa za bei', style: AppText.bodyStrong),
                  subtitle: Text(
                    'Bei za mazao yako zinapobadilika',
                    style: AppText.small,
                  ),
                ),
                const Divider(),
                SwitchListTile(
                  value: _weatherAlerts,
                  onChanged: (value) => setState(() => _weatherAlerts = value),
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(
                    Icons.wb_cloudy_rounded,
                    color: AppColors.info,
                  ),
                  title: Text(
                    'Arifa za hali ya hewa',
                    style: AppText.bodyStrong,
                  ),
                  subtitle: Text(
                    'Mvua, joto na tahadhari za shambani',
                    style: AppText.small,
                  ),
=======
              _MenuSectionHeader(title: 'Arifa'),
              const SizedBox(height: AppSpacing.sm),
              MkCard(
                shadow: AppShadows.soft,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Column(
                  children: [
                    SwitchListTile(
                      value: AppScope.of(context).setting('priceAlerts', fallback: true),
                      onChanged: (value) =>
                          AppScope.read(context).setSetting('priceAlerts', value),
                      contentPadding: EdgeInsets.zero,
                      secondary: const Icon(Icons.trending_up_rounded, color: AppColors.primary),
                      title: Text('Arifa za bei', style: AppText.bodyStrong),
                      subtitle: Text(
                        'Bei za mazao yako zinapobadilika',
                        style: AppText.small,
                      ),
                    ),
                    const Divider(),
                    SwitchListTile(
                      value: AppScope.of(context).setting('weatherAlerts', fallback: true),
                      onChanged: (value) =>
                          AppScope.read(context).setSetting('weatherAlerts', value),
                      contentPadding: EdgeInsets.zero,
                      secondary: const Icon(Icons.wb_cloudy_rounded, color: AppColors.info),
                      title: Text('Arifa za hali ya hewa', style: AppText.bodyStrong),
                      subtitle: Text(
                        'Mvua, joto na tahadhari za shambani',
                        style: AppText.small,
                      ),
                    ),
                    const Divider(),
                    SwitchListTile(
                      value: AppScope.of(context).setting('community', fallback: false),
                      onChanged: (value) =>
                          AppScope.read(context).setSetting('community', value),
                      contentPadding: EdgeInsets.zero,
                      secondary: const Icon(Icons.forum_outlined, color: AppColors.accent),
                      title: Text('Majibu ya jamii', style: AppText.bodyStrong),
                      subtitle: Text(
                        'Wakati mtu anajibu swali lako',
                        style: AppText.small,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              _MenuSectionHeader(title: 'Lugha na data'),
              const SizedBox(height: AppSpacing.sm),
              MkCard(
                shadow: AppShadows.soft,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(
                        Icons.translate_rounded,
                        color: AppColors.primaryDark,
                      ),
                      title: Text('Lugha ya mfumo', style: AppText.bodyStrong),
                      subtitle: Text(_language, style: AppText.small),
                      trailing: const Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.muted,
                      ),
                      onTap: () async {
                        final selected = await showAppSheet<String>(
                          context,
                          child: _LanguageSheet(current: _language),
                        );
                        if (!context.mounted || selected == null) return;
                        setState(() => _language = selected);
                        showAppSnack(context, 'Lugha imebadilishwa: $selected');
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      value: AppScope.of(context).setting('dataSaver', fallback: false),
                      onChanged: (value) =>
                          AppScope.read(context).setSetting('dataSaver', value),
                      contentPadding: EdgeInsets.zero,
                      secondary: const Icon(Icons.data_saver_on_rounded, color: AppColors.muted),
                      title: Text('Hifadhi data', style: AppText.bodyStrong),
                      subtitle: Text(
                        'Pakia picha zenye ubora wa chini kuokoa bando',
                        style: AppText.small,
                      ),
                    ),
                  ],
>>>>>>> Stashed changes
                ),
                const Divider(),
                SwitchListTile(
                  value: _communityUpdates,
                  onChanged: (value) =>
                      setState(() => _communityUpdates = value),
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(
                    Icons.forum_outlined,
                    color: AppColors.accent,
                  ),
                  title: Text('Majibu ya jamii', style: AppText.bodyStrong),
                  subtitle: Text(
                    'Wakati mtu anajibu swali lako',
                    style: AppText.small,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          _MenuSectionHeader(title: 'Lugha na data'),
          const SizedBox(height: AppSpacing.sm),
          MkCard(
            shadow: AppShadows.soft,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.translate_rounded,
                    color: AppColors.primaryDark,
                  ),
                  title: Text('Lugha ya mfumo', style: AppText.bodyStrong),
                  subtitle: Text(language, style: AppText.small),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.muted,
                  ),
                  onTap: () async {
                    final selected = await showAppSheet<String>(
                      context,
                      child: _LanguageSheet(current: languageCode),
                    );
                    if (!context.mounted || selected == null) return;
                    await state.setLocale(Locale(selected));
                    if (!context.mounted) return;
                    showAppSnack(context, 'Lugha imebadilishwa');
                  },
                ),
                const Divider(),
                SwitchListTile(
                  value: _dataSaver,
                  onChanged: (value) => setState(() => _dataSaver = value),
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(
                    Icons.data_saver_on_rounded,
                    color: AppColors.muted,
                  ),
                  title: Text('Hifadhi data', style: AppText.bodyStrong),
                  subtitle: Text(
                    'Pakia picha zenye ubora wa chini kuokoa bando',
                    style: AppText.small,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          _MenuSectionHeader(title: 'Kuhusu'),
          const SizedBox(height: AppSpacing.sm),
          MkCard(
            shadow: AppShadows.soft,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.agriculture_rounded,
                    color: AppColors.primary,
                  ),
                  title: Text('Mkulima App', style: AppText.bodyStrong),
                  subtitle: Text('Toleo 1.0.0', style: AppText.small),
                ),
                const Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.privacy_tip_outlined,
                    color: AppColors.muted,
                  ),
                  title: Text('Sera ya faragha', style: AppText.bodyStrong),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.muted,
                  ),
                  onTap: () => pushScreen(context, const PrivacyScreen()),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          MkButton(
            label: 'Toka kwenye akaunti',
            icon: Icons.logout_rounded,
            variant: MkButtonVariant.danger,
            onPressed: () async {
              final confirmed = await showConfirmDialog(
                context,
                title: 'Toka kwenye akaunti?',
                message: 'Utahitaji kuingia tena kwa namba yako ya simu ili kuendelea.',
                confirmLabel: 'Toka',
                destructive: true,
              );
              if (confirmed && context.mounted) {
                final state = AppScope.read(context);
                final navigator = Navigator.of(context);
                final done = await runAction(
                  context,
                  loading: 'Inatoka…',
                  action: state.signOut,
                  success: 'Umetoka kwenye akaunti',
                );
                if (done) navigator.popUntil((route) => route.isFirst);
              }
            },
          ),
        ],
      ),
    );
  }
}

class _LanguageSheet extends StatelessWidget {
  const _LanguageSheet({required this.current});

  final String current;

  @override
  Widget build(BuildContext context) {
    const languages = [
<<<<<<< HEAD
      ('sw', 'Kiswahili', 'Lugha chaguomsingi ya Mkulima'),
      ('en', 'English', 'English language version'),
=======
      ('Kiswahili', 'Lugha chaguomsingi ya Mkulima'),
      ('English', 'Inakuja: tafsiri bado haijakamilika'),
>>>>>>> 563c58f (ui improved)
    ];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          0,
          AppSpacing.page,
          AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SheetHandle(),
            const SizedBox(height: AppSpacing.lg),
            const SheetHeader(
              title: 'Chagua lugha',
              subtitle: 'Chagua lugha unayopendelea kutumia kwenye programu',
            ),
            const SizedBox(height: AppSpacing.sm),
            for (final (code, lang, desc) in languages)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(lang, style: AppText.bodyStrong),
                subtitle: Text(desc, style: AppText.small),
                trailing: code == current
                    ? const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.primary,
                      )
                    : null,
<<<<<<< HEAD
                onTap: () => Navigator.of(context).pop(code),
=======
                enabled: lang == 'Kiswahili',
                onTap: () => Navigator.of(context).pop(lang),
>>>>>>> 563c58f (ui improved)
              ),
          ],
        ),
      ),
    );
  }
}

class _MenuSectionHeader extends StatelessWidget {
  const _MenuSectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: AppText.h2);
  }
}
