import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/record_table.dart';
import '../../data/app_spec.dart';
import 'package:clock/clock.dart';

class ReportPage extends StatelessWidget {
  const ReportPage({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final entries = state.entries;
    final lines = _buildLines(entries, lang);
    return Scaffold(
      appBar: AppBar(title: Text(spec.reportTitle(lang), maxLines: 2, overflow: TextOverflow.ellipsis)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(spec.name(lang),
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    lang == 'ar'
                        ? 'أُعدّ في ${readableDate(clock.now(), lang)}'
                        : 'Prepared ${readableDate(clock.now(), lang)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Text(_span(lang),
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (entries.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  lang == 'ar'
                      ? 'لا يوجد تسجيل بعد. سجّل أول يوم من صفحة السجل، وسيظهر الملخص هنا تلقائياً.'
                      : 'Nothing recorded yet. Log a day from the log screen and this summary builds itself.',
                  style: const TextStyle(height: 1.6),
                ),
              ),
            )
          else
            RecordTable(entries: entries, lang: lang, shortLabels: _short),
          const SizedBox(height: 12),
          if (entries.isNotEmpty)
          FilledButton.tonalIcon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: lines.join('\n')));
              if (!context.mounted) return;
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(t('saved', lang))));
            },
            icon: const Icon(Icons.copy_all_outlined),
            label: Text(t('share_report', lang)),
          ),
          const SizedBox(height: 12),
          Text(
            spec.disclaimer(lang),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  String _span(String lang) {
    final entries = state.entries;
    final count = '${lat(entries.length)} ${t('entries', lang)}';
    if (entries.isEmpty) return count;
    final newest = shortDate(entries.first.date, lang);
    final oldest = shortDate(entries.last.date, lang);
    if (newest == oldest) return '$count · $newest';
    return lang == 'ar'
        ? '$count · من $oldest إلى $newest'
        : '$count · $oldest to $newest';
  }

  static const _short = <String, List<String>>{
    'pain': ['Pain', 'الألم'],
    'stool': ['Stool', 'البراز'],
  };

  List<String> _buildLines(List<LogEntry> entries, String lang) {
    final lines = <String>[];
    lines.add('${spec.name(lang)} - ${spec.reportTitle(lang)}');
    if (entries.isEmpty) return lines;
    lines.add('${t('entries', lang)}: ${lat(entries.length)} '
        '${readableDate(entries.last.date, lang)} - ${readableDate(entries.first.date, lang)}');
    lines.add('');
    lines.addAll(recordTableLines(entries, lang, shortLabels: _short));
    return lines;
  }
}
