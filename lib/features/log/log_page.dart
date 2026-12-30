import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/monetize/fullscreen_ads.dart';
import '../../core/review_prompt.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/artwork.dart';
import '../../core/widgets/widgets.dart';
import '../../data/app_spec.dart';
import '../../spec.dart';

/// The diary tab: one big button to log today, then the history with
/// clear Edit and Delete text buttons on every entry.
class LogPage extends StatelessWidget {
  const LogPage({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final entries = state.entries;
    return Scaffold(
      appBar: AppBar(
          title: Text(t('log', lang),
              maxLines: 2, overflow: TextOverflow.ellipsis)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          if (state.flag('log_explained') == null)
            Card(
              color: GutColors.teal.withValues(alpha: 0.10),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lang == 'ar'
                          ? 'كيف تسجّل يومك؟'
                          : 'How the diary works',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      lang == 'ar'
                          ? 'كل صفحة فيها سؤال واحد، والتسجيل يأخذ دقيقة في اليوم. مثال: اليوم الألم 4 والانتفاخ 6، وبعد أسبوعين يبين لك التطبيق أي طعام تكرر في أيامك الصعبة. ويمكنك تعديل أي تسجيل أو تحذفه في أي وقت.'
                          : 'One question per page, one minute a day. Example: today your pain is 4 and bloating is 6; after two weeks the app shows which foods appeared on your worse days. You can edit or delete any entry at any time.',
                      style: const TextStyle(height: 1.5),
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: () =>
                            state.setFlag('log_explained', '1'),
                        child: Text(t('understood', lang)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          FilledButton.icon(
            key: const Key('log_today_button'),
            onPressed: () => openLogWizard(context, state),
            icon: const Icon(Icons.edit_note, size: 26),
            label: Text(t('log_today', lang),
                style:
                    const TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
            style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(64)),
          ),
          SectionLabel(t('history', lang)),
          if (entries.isEmpty) EmptyNote(t('no_entries', lang)),
          for (var i = 0; i < entries.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor:
                                GutColors.forIndex(i).withValues(alpha: 0.16),
                            child: Icon(Icons.calendar_today_outlined,
                                color: GutColors.forIndex(i)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(readableDate(entries[i].date, lang),
                                style:
                                    Theme.of(context).textTheme.titleMedium),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(_describe(entries[i], lang),
                          style: const TextStyle(height: 1.5)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => openLogWizard(context, state,
                                editIndex: i),
                            child: Text(t('edit', lang)),
                          ),
                          TextButton(
                            onPressed: () =>
                                _confirmDelete(context, entries[i], i),
                            child: Text(t('delete', lang),
                                style: const TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
      BuildContext context, LogEntry entry, int index) async {
    final lang = state.lang;
    final date = readableDate(entry.date, lang);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t('delete_entry_q', lang)),
        content: Text(lang == 'ar'
            ? 'سيُحذف تسجيل $date من هذا الهاتف نهائياً.'
            : 'The entry for $date will be deleted from this phone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(t('cancel', lang)),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(t('delete', lang)),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await state.removeEntry(index);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t('deleted', lang)),
        action: SnackBarAction(
          label: t('undo', lang),
          onPressed: () => state.addEntry(entry),
        ),
      ),
    );
  }

  String _describe(LogEntry entry, String lang) {
    final parts = <String>[];
    for (final field in spec.logFields) {
      final value = entry.values[field.key];
      if (value == null || value.toString().isEmpty) continue;
      var text = value.toString();
      if (field.kind == FieldKind.choice) {
        for (final choice in field.choices) {
          if (choice.value == text) text = choice.label(lang);
        }
      }
      parts.add('${field.label(lang)}: ${lat(text)}');
    }
    if (entry.note.isNotEmpty) parts.add(entry.note);
    return parts.join('  ·  ');
  }
}

Future<void> openLogWizard(BuildContext context, AppState state,
    {int? editIndex}) {
  return Navigator.of(context).push(
    MaterialPageRoute(
        builder: (_) => LogWizardPage(state: state, editIndex: editIndex)),
  );
}

/// One question per page. Back steps to the previous question and
/// never exits; the last page reviews everything before saving.
class LogWizardPage extends StatefulWidget {
  const LogWizardPage({super.key, required this.state, this.editIndex});
  final AppState state;
  final int? editIndex;

  @override
  State<LogWizardPage> createState() => _LogWizardPageState();
}

class _LogWizardPageState extends State<LogWizardPage> {
  int _step = 0;
  late final Map<String, Object?> _values;
  late final TextEditingController _note;
  late final TextEditingController _triggerText;

  int get _questionCount => spec.logFields.length + 1; // + note page
  bool get _isReview => _step >= _questionCount;

  @override
  void initState() {
    super.initState();
    final existing = widget.editIndex == null
        ? null
        : widget.state.entries[widget.editIndex!];
    _values = {
      for (final field in spec.logFields)
        field.key: existing?.values[field.key] ??
            (field.kind == FieldKind.choice
                ? (field.choices.isEmpty ? '' : field.choices[3.clamp(0, field.choices.length - 1)].value)
                : field.kind == FieldKind.text
                    ? ''
                    : field.key == 'sleep'
                        ? 7
                        : field.key == 'water'
                            ? 4
                            : field.min),
    };
    _note = TextEditingController(text: existing?.note ?? '');
    _triggerText =
        TextEditingController(text: '${_values['trigger'] ?? ''}');
  }

  @override
  void dispose() {
    _note.dispose();
    _triggerText.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    _values['trigger'] = _triggerText.text.trim();
    final existing = widget.editIndex == null
        ? null
        : widget.state.entries[widget.editIndex!];
    final entry = LogEntry(
      date: existing?.date ?? clock.now(),
      values: Map<String, Object?>.from(_values),
      note: _note.text.trim(),
    );
    if (widget.editIndex == null) {
      await widget.state.addEntry(entry);
    } else {
      await widget.state.updateEntry(widget.editIndex!, entry);
    }
    if (!mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t('saved', widget.state.lang))));
    // Natural break after a saved entry: interstitial (capped, Pro
    // exempt) and, rarely, the rating prompt after this value moment.
    FullscreenAds.maybeShowInterstitial();
    if (widget.state.entries.length >= 3) {
      ReviewPrompt.maybeAskAfterValueMoment();
    }
  }

  String _questionTitle(LogField field, String lang) {
    final ar = lang == 'ar';
    switch (field.key) {
      case 'pain':
        return ar ? 'كم وجع بطنك اليوم؟' : 'How is your tummy pain today?';
      case 'bloating':
        return ar ? 'كم تشعر بالانتفاخ اليوم؟' : 'How bloated do you feel today?';
      case 'stool':
        return ar ? 'كيف كان البراز اليوم؟' : 'What was your stool like?';
      case 'trigger':
        return ar
            ? 'هل هناك طعام تشك أنه أتعبك اليوم؟'
            : 'Do you suspect a food today?';
      case 'sleep':
        return ar ? 'كيف كان نومك البارحة؟' : 'How did you sleep last night?';
      case 'water':
        return ar ? 'كم كوب ماء شربت اليوم؟' : 'How many glasses of water?';
      case 'stress':
        return ar ? 'كم كنت متوتراً اليوم؟' : 'How stressed are you today?';
      default:
        return field.label(lang);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.state.lang;
    final ar = lang == 'ar';
    final total = _questionCount + 1;
    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _step > 0) setState(() => _step--);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
              _isReview
                  ? (ar ? 'راجع ثم احفظ' : 'Review and save')
                  : '${t('step', lang)} ${lat(_step + 1)} ${t('of_word', lang)} ${lat(total)}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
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
                const SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    child: _isReview
                        ? _review(lang)
                        : _step == spec.logFields.length
                            ? _notePage(lang)
                            : _question(spec.logFields[_step], lang),
                  ),
                ),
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
                        key: const Key('wizard_next'),
                        onPressed: _isReview
                            ? _save
                            : () => setState(() => _step++),
                        style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(58)),
                        child: Text(
                            _isReview ? t('save', lang) : t('next', lang),
                            style: const TextStyle(
                                fontSize: 19, fontWeight: FontWeight.w900)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _question(LogField field, String lang) {
    final color = GutColors.forIndex(_step);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: CircleAvatar(
            radius: 34,
            backgroundColor: color.withValues(alpha: 0.16),
            child: Icon(_iconFor(field.key), size: 36, color: color),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _questionTitle(field, lang),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        if (field.helper(lang).isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(field.helper(lang),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium),
        ],
        const SizedBox(height: 24),
        _input(field, lang, color),
      ],
    );
  }

  IconData _iconFor(String key) {
    switch (key) {
      case 'pain':
        return Icons.healing_outlined;
      case 'bloating':
        return Icons.bubble_chart_outlined;
      case 'stool':
        return Icons.wc_outlined;
      case 'trigger':
        return Icons.restaurant_outlined;
      case 'sleep':
        return Icons.bedtime_outlined;
      case 'water':
        return Icons.water_drop_outlined;
      case 'stress':
        return Icons.psychology_outlined;
      default:
        return Icons.edit_note_outlined;
    }
  }

  Widget _input(LogField field, String lang, Color color) {
    switch (field.kind) {
      case FieldKind.scale:
        final current = (_values[field.key] as num?)?.toInt() ?? field.min;
        final ar = lang == 'ar';
        final word = current == 0
            ? (ar ? 'لا شيء' : 'None')
            : current <= 3
                ? (ar ? 'خفيف' : 'Mild')
                : current <= 6
                    ? (ar ? 'متوسط' : 'Medium')
                    : current <= 8
                        ? (ar ? 'قوي' : 'Strong')
                        : (ar ? 'شديد جداً' : 'Very strong');
        return Column(
          children: [
            Icon(faceForScale(current, field.max),
                size: 84, color: GutColors.scale(current, field.max)),
            const SizedBox(height: 8),
            Text('${lat(current)} · $word',
                style: const TextStyle(
                    fontSize: 30, fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 14,
                thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 16),
                activeTrackColor: GutColors.scale(current, field.max),
              ),
              child: Slider(
                value: current.toDouble(),
                min: field.min.toDouble(),
                max: field.max.toDouble(),
                divisions: field.max - field.min,
                label: lat(current),
                onChanged: (v) =>
                    setState(() => _values[field.key] = v.round()),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(lat(field.min),
                    style: const TextStyle(fontWeight: FontWeight.w800)),
                Text(lat(field.max),
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              ],
            ),
          ],
        );
      case FieldKind.choice:
        final current = '${_values[field.key] ?? ''}';
        return Column(
          children: [
            for (final choice in field.choices)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () =>
                      setState(() => _values[field.key] = choice.value),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: current == choice.value
                            ? GutColors.teal
                            : Theme.of(context).colorScheme.outlineVariant,
                        width: current == choice.value ? 3 : 1,
                      ),
                      color: current == choice.value
                          ? GutColors.teal.withValues(alpha: 0.10)
                          : Colors.white,
                    ),
                    child: Row(
                      children: [
                        BristolShape(
                            type: int.tryParse(choice.value) ?? 4),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(choice.label(lang),
                              style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800)),
                        ),
                        if (current == choice.value)
                          const Icon(Icons.check_circle,
                              color: GutColors.teal, size: 28),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      case FieldKind.number:
        final current = (_values[field.key] as num?)?.toInt() ?? field.min;
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < 8; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Icon(
                      i < current
                          ? Icons.water_drop
                          : Icons.water_drop_outlined,
                      size: 34,
                      color: i < current
                          ? GutColors.sky
                          : GutColors.sky.withValues(alpha: 0.35),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(lat(current),
                style: const TextStyle(
                    fontSize: 44, fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  onPressed: current > field.min
                      ? () => setState(() => _values[field.key] = current - 1)
                      : null,
                  style: OutlinedButton.styleFrom(
                      minimumSize: const Size(72, 58)),
                  child: const Text('-',
                      style:
                          TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                ),
                const SizedBox(width: 16),
                FilledButton(
                  onPressed: current < field.max
                      ? () => setState(() => _values[field.key] = current + 1)
                      : null,
                  style: FilledButton.styleFrom(
                      minimumSize: const Size(72, 58)),
                  child: const Text('+',
                      style:
                          TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                ),
              ],
            ),
          ],
        );
      case FieldKind.text:
        final ar = lang == 'ar';
        final chips = <String>[
          ar ? 'بصل' : 'Onion',
          ar ? 'ثوم' : 'Garlic',
          ar ? 'حليب' : 'Milk',
          ar ? 'خبز قمح' : 'Wheat bread',
          ar ? 'تفاح' : 'Apple',
          ar ? 'عدس' : 'Lentils',
          ar ? 'قهوة' : 'Coffee',
          ar ? 'لا شيء' : 'Nothing',
        ];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                for (var i = 0; i < chips.length; i++)
                  ChoiceChip(
                    label: Text(chips[i],
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w800)),
                    selected: _triggerText.text == chips[i],
                    selectedColor:
                        GutColors.forIndex(i).withValues(alpha: 0.25),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    onSelected: (_) => setState(() {
                      _triggerText.text =
                          chips[i] == (ar ? 'لا شيء' : 'Nothing')
                              ? ''
                              : chips[i];
                      _values[field.key] = _triggerText.text;
                    }),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _triggerText,
              style: const TextStyle(fontSize: 18),
              decoration: InputDecoration(
                labelText: field.label(lang),
                helperText: t('optional', lang),
              ),
              onChanged: (v) => _values[field.key] = v,
            ),
          ],
        );
    }
  }

  Widget _notePage(String lang) {
    final ar = lang == 'ar';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: CircleAvatar(
            radius: 34,
            backgroundColor: GutColors.violet.withValues(alpha: 0.16),
            child: const Icon(Icons.sticky_note_2_outlined,
                size: 36, color: GutColors.violet),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          ar ? 'هل تريد كتابة ملاحظة عن اليوم؟' : 'Any note about today?',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 6),
        Text(t('optional', lang),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 24),
        TextField(
          controller: _note,
          minLines: 3,
          maxLines: 6,
          style: const TextStyle(fontSize: 18),
          decoration: InputDecoration(labelText: t('notes', lang)),
        ),
      ],
    );
  }

  Widget _review(String lang) {
    _values['trigger'] = _triggerText.text.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const GutDiaryArt(height: 120),
        const SizedBox(height: 12),
        for (var i = 0; i < spec.logFields.length; i++)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor:
                    GutColors.forIndex(i).withValues(alpha: 0.16),
                child: Icon(_iconFor(spec.logFields[i].key),
                    color: GutColors.forIndex(i)),
              ),
              title: Text(spec.logFields[i].label(lang),
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: Text(_valueText(spec.logFields[i], lang),
                  style: const TextStyle(fontSize: 17)),
              trailing: TextButton(
                onPressed: () => setState(() => _step = i),
                child: Text(t('edit', lang)),
              ),
            ),
          ),
        if (_note.text.trim().isNotEmpty)
          Card(
            child: ListTile(
              title: Text(t('notes', lang),
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: Text(_note.text.trim()),
            ),
          ),
      ],
    );
  }

  String _valueText(LogField field, String lang) {
    final value = _values[field.key];
    if (value == null || '$value'.isEmpty) {
      return lang == 'ar' ? 'لا شيء' : 'Nothing';
    }
    if (field.kind == FieldKind.choice) {
      for (final choice in field.choices) {
        if (choice.value == '$value') return choice.label(lang);
      }
    }
    return lat('$value');
  }
}
