import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'core/double_back_exit.dart';
import 'core/l10n/digits.dart';
import 'core/l10n/strings.dart';
import 'core/monetize/ad_banner.dart';
import 'core/monetize/ads_init.dart';
import 'core/monetize/billing.dart';
import 'core/monetize/fullscreen_ads.dart';
import 'core/monetize/paywall.dart';
import 'core/monetize/rewarded_ad.dart';
import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/artwork.dart';
import 'data/app_spec.dart';
import 'features/guide/guide_page.dart';
import 'features/home/home_page.dart';
import 'features/log/log_page.dart';
import 'features/patterns/patterns_page.dart';
import 'features/settings/settings_page.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final locale = state.locale;
        return MaterialApp(
          title: spec.name(locale.languageCode),
          debugShowCheckedModeBanner: false,
          theme: buildTheme(spec),
          locale: locale,
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          builder: (context, child) {
            return Directionality(
              textDirection: locale.languageCode == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: state.onboarded
              ? AppShell(state: state)
              : OnboardingPage(state: state),
        );
      },
    );
  }
}

/// One question per page: language, goal, stage, then the honest
/// disclaimer, then the paywall once (close shows the discount offer,
/// closing that goes home).
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.state});
  final AppState state;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int _step = 0;
  String? _goal;
  String? _stage;

  Future<void> _finish() async {
    if (_goal != null) await widget.state.setFlag('goal', _goal!);
    if (_stage != null) await widget.state.setFlag('stage', _stage!);
    // Paywall once, right after onboarding. Not for Pro. Shown before
    // completeOnboarding switches the root, or this context unmounts
    // and the sheet never appears.
    if (!Billing.isPro.value && mounted) {
      await showPaywall(context, lang: widget.state.lang);
    }
    await widget.state.completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final ar = lang == 'ar';
    const total = 4;
    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _step > 0) setState(() => _step--);
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (_step + 1) / total,
                    minHeight: 10,
                    backgroundColor: GutColors.teal.withValues(alpha: 0.15),
                    color: GutColors.teal,
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(child: SingleChildScrollView(child: _page(lang))),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (_step > 0)
                      OutlinedButton(
                        onPressed: () => setState(() => _step--),
                        style: OutlinedButton.styleFrom(
                            minimumSize: const Size(110, 58)),
                        child: Text(t('back', lang),
                            style: const TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w800)),
                      ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        key: const Key('onboarding_next'),
                        onPressed: _step == total - 1
                            ? _finish
                            : () => setState(() => _step++),
                        style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(58)),
                        child: Text(
                          _step == 0
                              ? t('start', lang)
                              : _step == total - 1
                                  ? t('understood', lang)
                                  : t('next', lang),
                          style: const TextStyle(
                              fontSize: 19, fontWeight: FontWeight.w900),
                        ),
                      ),
                    ),
                  ],
                ),
                if (_step > 0 && _step < total - 1)
                  TextButton(
                    onPressed: () => setState(() => _step++),
                    child: Text(t('skip', lang)),
                  ),
                Text(
                  '${t('step', lang)} ${lat(_step + 1)} ${t('of_word', lang)} ${lat(total)}',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (ar) const SizedBox.shrink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _page(String lang) {
    final ar = lang == 'ar';
    switch (_step) {
      case 0:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const GutDiaryArt(height: 190),
            const SizedBox(height: 10),
            Text(spec.name(lang),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(spec.tagline(lang),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 22),
            Text(ar ? 'اختر لغتك' : 'What is your language?',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ChoiceCard(
                    label: 'العربية',
                    oneLine: true,
                    icon: Icons.language,
                    color: GutColors.teal,
                    selected: lang == 'ar',
                    onTap: () => widget.state.setLocale('ar'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ChoiceCard(
                    label: 'English',
                    oneLine: true,
                    icon: Icons.language,
                    color: GutColors.coral,
                    selected: lang == 'en',
                    onTap: () => widget.state.setLocale('en'),
                  ),
                ),
              ],
            ),
          ],
        );
      case 1:
        return _question(
          lang,
          ar ? 'ما الذي تريده؟' : 'What is your goal?',
          [
            ('triggers', Icons.search,
                ar ? 'أعرف ما يزعجني من الطعام' : 'Find foods that bother me'),
            ('track', Icons.show_chart,
                ar ? 'أتابع أعراضي يوماً بيوم' : 'Track my symptoms daily'),
            ('doctor', Icons.assignment_outlined,
                ar ? 'أجهّز ملخصاً لزيارة الطبيب' : 'Prepare a summary for my visit'),
            ('fodmap', Icons.route_outlined,
                ar ? 'أمشي على مراحل الفودماب' : 'Follow the FODMAP stages'),
          ],
          _goal,
          (v) => setState(() => _goal = v),
        );
      case 2:
        return _question(
          lang,
          ar ? 'في أي مرحلة أنت؟' : 'Where are you now?',
          [
            ('new', Icons.eco_outlined,
                ar ? 'أبدأ من الصفر' : 'New, starting to log'),
            ('baseline', Icons.menu_book_outlined,
                ar ? 'أسجّل أكلي كالعادة' : 'Logging my usual food'),
            ('restriction', Icons.filter_alt_outlined,
                ar ? 'أخفف أطعمة معينة' : 'In the restriction stage'),
            ('testing', Icons.science_outlined,
                ar ? 'أجرّب الأطعمة واحداً واحداً' : 'Testing food groups'),
          ],
          _stage,
          (v) => setState(() => _stage = v),
        );
      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: CircleAvatar(
                radius: 36,
                backgroundColor: GutColors.amber.withValues(alpha: 0.2),
                child: const Icon(Icons.health_and_safety_outlined,
                    size: 38, color: GutColors.amber),
              ),
            ),
            const SizedBox(height: 16),
            Text(t('disclaimer', lang),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(spec.disclaimer(lang),
                    style: const TextStyle(fontSize: 17, height: 1.6)),
              ),
            ),
            const SizedBox(height: 12),
            Text(t('free_forever', lang),
                style: Theme.of(context).textTheme.bodyLarge),
          ],
        );
    }
  }

  Widget _question(
    String lang,
    String title,
    List<(String, IconData, String)> options,
    String? selected,
    void Function(String) onPick,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const GutDiaryArt(height: 110),
        const SizedBox(height: 10),
        Text(title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 20),
        for (var i = 0; i < options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _ChoiceCard(
              label: options[i].$3,
              icon: options[i].$2,
              color: GutColors.forIndex(i),
              selected: selected == options[i].$1,
              onTap: () => onPick(options[i].$1),
            ),
          ),
      ],
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
    this.oneLine = false,
  });
  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  /// Language names must never break across lines (العرب/ية, Engl/ish):
  /// the check is an overlay badge, never a Row sibling squeezing the
  /// label, and a one-line label scales down instead of wrapping.
  /// Long option labels keep wrapping naturally to two lines.
  final bool oneLine;

  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(fontSize: 18, fontWeight: FontWeight.w900);
    final labelText = oneLine
        ? FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(label,
                softWrap: false, maxLines: 1, style: labelStyle),
          )
        : Text(label, softWrap: true, style: labelStyle);
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: oneLine ? 12 : 16, vertical: 18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: selected
                      ? color
                      : Theme.of(context).colorScheme.outlineVariant,
                  width: selected ? 3 : 1),
              color: selected ? color.withValues(alpha: 0.13) : Colors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: color,
                  child: Icon(icon, color: Colors.white),
                ),
                const SizedBox(width: 10),
                Flexible(child: labelText),
              ],
            ),
          ),
          if (selected)
            PositionedDirectional(
              top: 6,
              end: 6,
              child: Icon(Icons.check_circle, color: color, size: 22),
            ),
        ],
      ),
    );
  }
}

/// The shell: five tabs, a slim bottom bar, the banner directly above
/// it (collapsing when unfilled or Pro), double-back-to-exit on home,
/// back to home from other tabs, and app-open ads on warm resume.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.state});
  final AppState state;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> with WidgetsBindingObserver {
  int _tab = 0;
  final DoubleBackExit _doubleBack = DoubleBackExit();
  DateTime? _backgroundedAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AdsInit.whenReady().then((_) {
      FullscreenAds.preload();
      RewardedAds.preload();
    });
    Billing.isPro.addListener(_onProChanged);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    Billing.isPro.removeListener(_onProChanged);
    super.dispose();
  }

  void _onProChanged() {
    AdsInit.pro = Billing.isPro.value;
    if (mounted) setState(() {});
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _backgroundedAt = clock.now();
    } else if (state == AppLifecycleState.resumed) {
      final at = _backgroundedAt;
      _backgroundedAt = null;
      if (at != null) {
        FullscreenAds.maybeShowAppOpen(clock.now().difference(at));
      }
    }
  }

  void _onBack() {
    if (_tab != 0) {
      setState(() => _tab = 0);
      _doubleBack.reset();
      return;
    }
    if (_doubleBack.registerPress(clock.now())) {
      SystemNavigator.pop();
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t('exit_notice', widget.state.lang)),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 150),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final pages = <Widget>[
      HomePage(
          state: widget.state,
          onOpenTab: (i) => setState(() => _tab = i)),
      LogPage(state: widget.state),
      PatternsPage(state: widget.state),
      GuidePage(state: widget.state),
      SettingsPage(state: widget.state),
    ];
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onBack();
      },
      child: Scaffold(
        body: IndexedStack(index: _tab, children: pages),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AdBanner(),
            NavigationBar(
              height: 62,
              selectedIndex: _tab,
              onDestinationSelected: (i) => setState(() => _tab = i),
              destinations: [
                NavigationDestination(
                    icon: const Icon(Icons.home_outlined),
                    selectedIcon: const Icon(Icons.home),
                    label: t('home', lang)),
                NavigationDestination(
                    icon: const Icon(Icons.menu_book_outlined),
                    selectedIcon: const Icon(Icons.menu_book),
                    label: t('log', lang)),
                NavigationDestination(
                    icon: const Icon(Icons.insights_outlined),
                    selectedIcon: const Icon(Icons.insights),
                    label: t('patterns', lang)),
                NavigationDestination(
                    icon: const Icon(Icons.local_library_outlined),
                    selectedIcon: const Icon(Icons.local_library),
                    label: t('guide', lang)),
                NavigationDestination(
                    icon: const Icon(Icons.settings_outlined),
                    selectedIcon: const Icon(Icons.settings),
                    label: t('settings', lang)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
