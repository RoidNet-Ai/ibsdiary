import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/widgets/artwork.dart';

/// The reintroduction board: the six FODMAP groups, each with its own verdict,
/// in the order you will test them. Only this app has it.
class SignatureSection extends StatelessWidget {
  const SignatureSection({super.key, required this.state});

  final AppState state;

  static const _groups = <List<String>>[
    ['fructans', 'Fructans', 'فركتان', 'onion, garlic, wheat, inulin',
        'بصل، ثوم، قمح، إينولين'],
    ['gos', 'GOS', 'غالاكتو', 'lentils, chickpeas, beans',
        'عدس، حمص، فاصولياء'],
    ['lactose', 'Lactose', 'لاكتوز', 'milk, soft cheese, yoghurt',
        'حليب، جبن طري، زبادي'],
    ['fructose', 'Excess fructose', 'فركتوز كثير', 'apple, pear, mango, honey',
        'تفاح، كمثرى، مانجو، عسل'],
    ['sorbitol', 'Sorbitol', 'سوربيتول', 'stone fruit, avocado, mint',
        'فواكه ذات نوى، أفوكادو، نعناع'],
    ['mannitol', 'Mannitol', 'مانيتول', 'mushrooms, cauliflower, celery',
        'فطر، قرنبيط، كرفس'],
  ];

  static const _states = ['untested', 'testing', 'tolerated', 'avoid'];

  String _label(String code, String lang) {
    switch (code) {
      case 'testing':
        return lang == 'ar' ? 'قيد التجربة' : 'Testing';
      case 'tolerated':
        return lang == 'ar' ? 'مقبول عندي' : 'Tolerated';
      case 'avoid':
        return lang == 'ar' ? 'أبتعد عنه' : 'Avoid';
      default:
        return lang == 'ar' ? 'لم أجرّبه بعد' : 'Untested';
    }
  }

  Color _tone(String code, ColorScheme scheme) {
    switch (code) {
      case 'testing':
        return const Color(0xFFB26A00);
      case 'tolerated':
        return const Color(0xFF1B7A4B);
      case 'avoid':
        return scheme.error;
      default:
        return scheme.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = state.lang;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          lang == 'ar'
              ? 'اضغط أي مجموعة لتغيير حالتها. جرّب مجموعة واحدة كل مرة، واجعل كل تجربة ثلاثة أيام.'
              : 'Tap a group to change its state. Test one at a time, three days per food.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 10),
        for (var gi = 0; gi < _groups.length; gi++)
          Builder(builder: (context) {
            final group = _groups[gi];
            return Builder(builder: (context) {
            const sample = {'Fructans': 'testing', 'GOS': 'avoid', 'Lactose': 'tolerated'};
            final current = state.showExample
                ? (sample[group[0]] ?? 'untested')
                : (state.flag('fodmap_${group[0]}') ?? 'untested');
            final tone = _tone(current, scheme);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  final next = _states[(_states.indexOf(current) + 1) % _states.length];
                  state.setFlag('fodmap_${group[0]}', next);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: tone.withValues(alpha: 0.5)),
                    color: GutColors.forIndex(gi).withValues(alpha: 0.10),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: GutColors.forIndex(gi),
                        child: Text(
                          (lang == 'ar' ? group[2] : group[1])
                              .substring(0, 1),
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lang == 'ar' ? group[2] : group[1],
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(lang == 'ar' ? group[4] : group[3],
                                style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                      Text(
                        _label(current, lang),
                        style: TextStyle(color: tone, fontWeight: FontWeight.w700, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            );
            });
          }),
      ],
    );
  }
}
