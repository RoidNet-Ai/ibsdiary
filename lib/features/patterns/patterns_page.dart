import 'package:material_ui/material_ui.dart';

import '../../core/l10n/arabic_counts.dart';
import '../../core/l10n/digits.dart';
import '../../core/state/app_state.dart';
import 'patterns.dart';
import 'package:clock/clock.dart';

/// The pattern screen: the last two weeks of the person's own scores as a
/// chart, and the foods that were logged on the worse days. It ranks his
/// record; it does not diagnose him, and it says so.
class PatternsPage extends StatelessWidget {
  const PatternsPage({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final ar = lang == 'ar';
    final scheme = Theme.of(context).colorScheme;
    final now = clock.now();
    final entries = state.showExample ? _exampleEntries(now, ar) : state.entries;
    final days = lastDays(entries, now: now);
    final stats = foodStats(days);
    final scale = days.isEmpty
        ? 1.0
        : days.map((day) => day.score).reduce((a, b) => a > b ? a : b);
    // The chart is a calendar, not a list of logged days: an empty day keeps
    // its column so a gap in the record reads as a gap, not as a good day.
    final series = scoreSeries(days, now: now);

    return Scaffold(
      appBar: AppBar(title: Text(ar ? 'الأنماط' : 'Patterns', maxLines: 2, overflow: TextOverflow.ellipsis)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Text(
            ar
                ? 'هذه قراءة من سجلك أنت، وليست تشخيصاً. نجمع أرقام كل يوم ونرتب الأطعمة التي أكلتها في أيامك الصعبة، حتى تراجعها بنفسك أو تعرضها على الطبيب.'
                : 'This is your own record, not a diagnosis. It adds up your daily scores and ranks the foods you logged on your worse days, so you can take it to your doctor or dietitian.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ar ? 'آخر 14 يوماً' : 'The last 14 days',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    ar
                        ? 'كل عمود يمثل يوماً، وطوله يبين متوسط الألم والانتفاخ في ذلك اليوم. العمود الفارغ يعني أنك لم تسجل شيئاً.'
                        : 'One column per day in the fortnight, as tall as the day\'s mean pain and bloating. An empty column is a day with no entry.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  if (days.isEmpty)
                    Text(
                      ar
                          ? 'لا يوجد تسجيل في آخر أسبوعين. سجّل يومك عدة أيام '
                            'وستظهر الصورة هنا، لأن أسبوعين من التسجيل يعطيان نتيجة أوضح.'
                          : 'No days logged in the past two weeks. Log how the day went for '
                            'a few days and the pattern appears here - a fortnight of '
                            'entries is what makes it say something.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    )
                  else
                    SizedBox(
                      height: 110,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (final day in series)
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 2),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    // One column is about eighteen pixels
                                    // wide on a small phone, so the score
                                    // label has to shrink to fit rather than
                                    // wrap: a wrapped label pushed the column
                                    // past the chart height and overflowed.
                                    SizedBox(
                                      width: double.infinity,
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          day == null
                                              ? ''
                                              : lat(day.score.toStringAsFixed(1)),
                                          maxLines: 1,
                                          softWrap: false,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall
                                              ?.copyWith(fontSize: 9),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Container(
                                      height: day == null
                                          ? 3
                                          : scale == 0
                                              ? 4
                                              : (day.score / scale) * 72 + 4,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4),
                                        color: day == null
                                            ? scheme.outlineVariant
                                            : day.score >= scale * 0.66
                                                ? scheme.error
                                                : day.score >= scale * 0.33
                                                    ? scheme.tertiary
                                                    : scheme.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          // The bars are coloured by how the day scored, and nothing on the
          // screen said so. A colour that carries meaning and has no key is
          // something the reader has to guess at. One paragraph of coloured
          // squares and words, so it wraps at any text size instead of
          // overflowing the way a row of items does.
          Text.rich(
            TextSpan(
              style: Theme.of(context).textTheme.bodySmall,
              children: [
                for (final key in [
                  (scheme.primary, ar ? 'يوم أهدأ' : 'quieter day'),
                  (scheme.tertiary, ar ? 'يوم عادي' : 'middling day'),
                  (scheme.error, ar ? 'من أسوأ أيامك' : 'one of your worse days'),
                  (scheme.outlineVariant, ar ? 'بلا تسجيل' : 'no entry'),
                ]) ...[
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsetsDirectional.only(end: 4),
                      decoration: BoxDecoration(
                        color: key.$1,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  TextSpan(text: '${key.$2}   '),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (stats.isNotEmpty) ...[
            Text(
              ar ? 'أطعمة تكررت في أيامك الصعبة' : 'Foods logged on your worse days',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            for (final stat in stats.take(6))
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              stat.food,
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              ar
                                  ? 'ظهر في ${arabicInDays(stat.days)}'
                                  : 'logged on ${stat.days} ${stat.days == 1 ? 'day' : 'days'}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            ar
                                ? 'متوسط الأعراض معه ${lat(stat.meanWith.toStringAsFixed(1))}'
                                : 'with ${stat.meanWith.toStringAsFixed(1)}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            ar
                                ? 'وبدونه ${lat(stat.meanWithout.toStringAsFixed(1))}'
                                : 'without ${stat.meanWithout.toStringAsFixed(1)}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ] else if (days.isNotEmpty)
            Text(
              ar
                  ? 'لم تكتب أي طعام تشك فيه خلال هذه الأيام، فلا يوجد شيء نرتبه. اكتب الطعام الذي تشك فيه عند تسجيل يومك.'
                  : 'No suspect food was logged on these days, so there is nothing to rank. Write the food in the suspect-food field when you log.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          const SizedBox(height: 8),
          for (final day in days.take(14))
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  SizedBox(
                    width: 88,
                    child: Text(
                      // "18/12" is a machine's date: the month could be
                      // either position and it is never written that way in
                      // Arabic.
                      shortDate(day.day, ar ? 'ar' : 'en'),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(
                    width: 44,
                    child: Text(
                      lat(day.score.toStringAsFixed(1)),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      day.foods.isEmpty
                          ? (ar ? 'بدون طعام مكتوب' : 'no food noted')
                          : day.foods.join(' · '),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// The first-run sample: five days with foods and scores, so the chart and
  /// the ranking show what they do before there is a real record.
  List<LogEntry> _exampleEntries(DateTime now, bool ar) {
    final sample = <(int, int, int, String)>[
      (0, 7, 6, ar ? 'بصل' : 'Onion'),
      (1, 6, 5, ar ? 'بصل' : 'Onion'),
      (2, 2, 1, ar ? 'أرز' : 'Rice'),
      (3, 8, 7, ar ? 'حليب' : 'Milk'),
      (4, 3, 2, ar ? 'أرز' : 'Rice'),
    ];
    return [
      for (final row in sample)
        LogEntry(
          date: now.subtract(Duration(days: row.$1, hours: 2)),
          values: {
            'pain': row.$2,
            'bloating': row.$3,
            'trigger': row.$4,
            'stress': 4,
          },
        ),
    ];
  }
}
