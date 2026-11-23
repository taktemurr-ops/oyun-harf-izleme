import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_harf_izleme/oyun_harf_izleme.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(harfIzlemeConfig.title.length, 33);
    expect(harfIzlemeConfig.tagline.length, 33);
    for (final s in harfIzlemeConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(harfIzlemeConfig.gameId, harfIzlemeId);
    expect(harfIzlemeRules.gameId, harfIzlemeId);
    expect(harfIzlemeConfig.kidsMode, isTrue);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(harfIzlemeRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: harfIzlemeId, optionalMechanics: harfIzlemeRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(harfIzlemeRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
