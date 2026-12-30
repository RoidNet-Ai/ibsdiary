import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/monetize/billing.dart';
import '../../core/monetize/native_ad_card.dart';
import '../../core/monetize/rewarded_ad.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/artwork.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../clinic/clinic_sheet_page.dart';
import '../foods/foods_page.dart';
import '../guide/guide_page.dart';
import '../log/log_page.dart';
import '../patterns/patterns_page.dart';
import '../program/program_page.dart';
import '../report/report_page.dart';
import '../settings/settings_page.dart';
import '../signature/signature_section.dart';
import '../trends/trends_page.dart';

/// Colourful home: hero art, today's one action, streak and week,
/// big coloured doors to every part of the app, the FODMAP board, a
/// labelled native ad in the list, and the red-flag card.
class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.state,
    this.onOpenTab,
    this.openMedicines,
    this.openSound,
  });

  final AppState state;

  /// Switch the shell tab (0 home, 1 diary, 2 patterns, 3 guide,
  /// 4 settings). Null when the page stands alone in a test.
  final void Function(int)? onOpenTab;
  final Future<void> Function(BuildContext)? openMedicines;
  final void Function(BuildContext)? openSound;

  void _push(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final ar = lang == 'ar';
    final done = state.displayDoneSteps;
    final total = spec.stepCount;
    return Scaffold(
      appBar: AppBar(
        title: Text(spec.name(lang), maxLines: 2, softWrap: true),
        actions: [
          IconButton(
            onPressed: () => onOpenTab != null
                ? onOpenTab!(4)
                : _push(context, SettingsPage(state: state)),
            icon: const Icon(Icons.settings_outlined),
            tooltip: t('settings', lang),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE3F4EE), Color(0xFFFFF1E2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(26),
            ),
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const GutDiaryArt(height: 150),
                Text(
                  spec.tagline(lang),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  key: const Key('home_log_today'),
                  onPressed: () => openLogWizard(context, state),
                  icon: const Icon(Icons.edit_note, size: 26),
                  label: Text(
                    state.loggedToday
                        ? (ar ? 'سجّل أيضاً اليوم' : 'Log again today')
                        : t('log_today', lang),
                    style: const TextStyle(
                        fontSize: 19, fontWeight: FontWeight.w900),
                  ),
                  style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(62)),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _MiniStat(
                        icon: Icons.local_fire_department_outlined,
                        color: GutColors.coral,
                        value: lat(state.streakDays),
                        label: ar ? 'أيام متتابعة' : 'day streak',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MiniStat(
                        icon: Icons.menu_book_outlined,
                        color: GutColors.teal,
                        value: lat(state.entries.length),
                        label: ar ? 'تسجيلات' : 'entries',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MiniStat(
                        icon: Icons.flag_outlined,
                        color: GutColors.violet,
                        value: total == 0
                            ? lat(0)
                            : '${lat(done)}/${lat(total)}',
                        label: ar ? 'خطوات منجزة' : 'steps',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (state.showExample) ...[
            const SizedBox(height: 12),
            Card(
              color: GutColors.amber.withValues(alpha: 0.16),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t('example_title', lang),
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(t('example_body', lang)),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: state.dismissExample,
                        child: Text(t('example_clear', lang)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          SectionLabel(t('quick_actions', lang)),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.74,
            children: [
              _Door(
                icon: Icons.insights_outlined,
                color: GutColors.coral,
                title: t('patterns', lang),
                subtitle:
                    ar ? 'ما الذي يزعجك؟' : 'Foods on your worse days',
                onTap: () => onOpenTab != null
                    ? onOpenTab!(2)
                    : _push(context, PatternsPage(state: state)),
              ),
              _Door(
                icon: Icons.show_chart,
                color: GutColors.sky,
                title: t('trends', lang),
                subtitle:
                    ar ? 'أعراضك في آخر أسبوعين' : 'The last fortnight at a glance',
                onTap: () => _push(context, TrendsPage(state: state)),
              ),
              _Door(
                icon: Icons.restaurant_outlined,
                color: GutColors.teal,
                title: t('foods', lang),
                subtitle: ar
                    ? '${lat(spec.foods.length)} صنفاً والكمية المناسبة'
                    : '${lat(spec.foods.length)} foods and portions',
                onTap: () => _push(context, FoodsPage(state: state)),
              ),
              _Door(
                icon: Icons.route_outlined,
                color: GutColors.violet,
                title: t('programme', lang),
                subtitle: ar
                    ? 'مراحل الفودماب بالترتيب'
                    : 'FODMAP stages, step by step',
                onTap: () => _push(context, ProgramPage(state: state)),
              ),
              _Door(
                icon: Icons.summarize_outlined,
                color: GutColors.amber,
                title: spec.reportTitle(lang),
                subtitle:
                    ar ? 'ملخص جاهز للإرسال' : 'A summary ready to copy',
                onTap: () => _push(context, ReportPage(state: state)),
              ),
              _Door(
                icon: Icons.menu_book_outlined,
                color: GutColors.rose,
                title: t('guide', lang),
                subtitle:
                    ar ? 'شرح بسيط وسهل' : 'Simple explanations, no jargon',
                onTap: () => onOpenTab != null
                    ? onOpenTab!(3)
                    : _push(context, GuidePage(state: state)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ValueListenableBuilder<bool>(
            valueListenable: Billing.isPro,
            builder: (context, pro, _) {
              if (pro || state.sheetUnlockedByReward) {
                return const SizedBox.shrink();
              }
              return Card(
                color: GutColors.violet.withValues(alpha: 0.12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: GutColors.violet,
                            child: Icon(Icons.play_circle_outline,
                                color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(t('rewarded_title', lang),
                                style:
                                    Theme.of(context).textTheme.titleMedium),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(t('rewarded_body', lang)),
                      const SizedBox(height: 10),
                      FilledButton.tonal(
                        key: const Key('rewarded_entry'),
                        onPressed: () async {
                          final earned = await RewardedAds.show();
                          if (!context.mounted) return;
                          if (earned) {
                            await state.unlockSheetByReward();
                            if (!context.mounted) return;
                            _push(context, ClinicSheetPage(state: state));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content:
                                        Text(t('rewarded_failed', lang))));
                          }
                        },
                        child: Text(t('rewarded_watch', lang)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          if (spec.weeks.isNotEmpty) ...[
            const SizedBox(height: 12),
            _WeekCard(state: state),
          ],
          SectionLabel(
              spec.signatureTitleAr.isNotEmpty && lang == 'ar'
                  ? spec.signatureTitleAr
                  : spec.signatureTitleEn),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SignatureSection(state: state),
            ),
          ),
          const SizedBox(height: 14),
          NativeAdCard(lang: lang),
          if (spec.redFlags.isNotEmpty)
            Card(
              color: const Color(0xFFFFF0EC),
              child: ListTile(
                leading: const Icon(Icons.health_and_safety_outlined,
                    color: Color(0xFFB3261E), size: 30),
                title: Text(t('red_flags', lang),
                    style: const TextStyle(
                        fontWeight: FontWeight.w900, fontSize: 18)),
                subtitle: Text(ar
                    ? 'لا تنتظر إذا ظهرت عندك'
                    : 'Signs that should not wait: see a doctor'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _push(context, _RedFlagPage(lang: lang)),
              ),
            ),
          SectionLabel(t('start_here', lang)),
          for (var i = 0; i < spec.sections.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        GutColors.forIndex(i).withValues(alpha: 0.16),
                    child: Text(lat(i + 1),
                        style: TextStyle(
                            color: GutColors.forIndex(i),
                            fontWeight: FontWeight.w900)),
                  ),
                  title: Text(spec.sections[i].title(lang),
                      maxLines: 2,
                      softWrap: true,
                      style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text(
                    spec.sections[i].subtitle(lang).isEmpty
                        ? spec.sections[i].items.first.title(lang)
                        : spec.sections[i].subtitle(lang),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _push(
                      context,
                      SectionPage(
                          section: spec.sections[i], state: state)),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            t('offline_note', lang),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
  });
  final IconData icon;
  final Color color;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 2),
          Text(value,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
          Text(label,
              textAlign: TextAlign.center,
              maxLines: 2,
              softWrap: true,
              style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _Door extends StatelessWidget {
  const _Door({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withValues(alpha: 0.13),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 19,
                backgroundColor: color,
                child: Icon(icon, color: Colors.white, size: 21),
              ),
              const SizedBox(height: 6),
              // Titles and subtitles wrap in full: no ellipsis ever
              // cuts a door label on a narrow phone or large text.
              Text(title,
                  maxLines: 2,
                  softWrap: true,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w900)),
              Text(subtitle,
                  maxLines: 3,
                  softWrap: true,
                  style: const TextStyle(fontSize: 13.5, height: 1.35)),
            ],
          ),
        ),
      ),
    );
  }
}

class _RedFlagPage extends StatelessWidget {
  const _RedFlagPage({required this.lang});
  final String lang;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title:
              Text(t('red_flags', lang), maxLines: 2, softWrap: true)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (var i = 0; i < spec.redFlags.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                color: const Color(0xFFFFF0EC),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.warning_amber_outlined,
                              color: Color(0xFFB3261E)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(spec.redFlags[i].title(lang),
                                style:
                                    Theme.of(context).textTheme.titleMedium),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(spec.redFlags[i].body(lang),
                          style: const TextStyle(height: 1.5)),
                    ],
                  ),
                ),
              ),
            ),
          Text(
            lang == 'ar'
                ? 'هذا التطبيق للمتابعة والتسجيل فقط، ولا يشخّص ولا يعالج. التشخيص والعلاج من الطبيب.'
                : 'This app is a diary and tracking tool only, not diagnosis or treatment. Diagnosis and treatment belong to your doctor.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

/// Which week of the programme the person is in, and today's next step.
class _WeekCard extends StatelessWidget {
  const _WeekCard({required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final start = state.dateFlag('programme_start');
    if (start == null) {
      return Card(
        color: GutColors.sky.withValues(alpha: 0.12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  lang == 'ar'
                      ? 'في أي أسبوع أنت الآن؟'
                      : 'Which week are you in?',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(
                lang == 'ar'
                    ? 'اختر تاريخ البداية، وسيعرض لك التطبيق خطوة اليوم دون أن تحسب الأسابيع بنفسك.'
                    : "Set the start date and the app shows today's step instead of asking you to count weeks.",
              ),
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton.tonal(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: clock.now(),
                      firstDate:
                          clock.now().subtract(const Duration(days: 400)),
                      lastDate: clock.now(),
                    );
                    if (picked != null) {
                      await state.setDateFlag('programme_start', picked);
                    }
                  },
                  child: Text(t('pick_date', lang)),
                ),
              ),
            ],
          ),
        ),
      );
    }
    final days = clock.now().difference(start).inDays;
    final weekIndex = (days ~/ 7).clamp(0, spec.weeks.length - 1);
    final week = spec.weeks[weekIndex];
    var nextIndex = -1;
    for (var i = 0; i < week.steps.length; i++) {
      if (!state.isStepDone('w${weekIndex}s$i')) {
        nextIndex = i;
        break;
      }
    }
    return Card(
      color: GutColors.teal.withValues(alpha: 0.12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${lang == 'ar' ? 'الأسبوع' : 'Week'} ${lat(weekIndex + 1)} · ${week.title(lang)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Pill('${lat(days + 1)} ${lang == 'ar' ? 'يوم' : 'days'}'),
              ],
            ),
            const SizedBox(height: 6),
            if (nextIndex < 0)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(lang == 'ar'
                    ? 'أنهيت خطوات هذا الأسبوع، والأسبوع القادم يبدأ تلقائياً.'
                    : "This week's steps are done. The next week starts on its own."),
              )
            else
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: false,
                onChanged: (_) =>
                    state.toggleStep('w${weekIndex}s$nextIndex'),
                title: Text(week.steps[nextIndex].title(lang),
                    maxLines: 3, softWrap: true),
                subtitle: Text(lang == 'ar' ? 'خطوة اليوم' : "Today's step"),
              ),
          ],
        ),
      ),
    );
  }
}
