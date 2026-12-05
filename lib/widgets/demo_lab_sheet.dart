import 'package:flutter/material.dart';
import '../models/cat_models.dart';
import '../screens/cat_adoption_dialog.dart';
import '../state/kinetic_controller.dart';
import '../theme/brutal_theme.dart';
import 'brutal_widgets.dart';

void showDemoLabSheet(BuildContext context, KineticController controller) {
  showModalBottomSheet(
    context: context,
    backgroundColor: BrutalColors.bgPitch,
    isScrollControlled: true,
    builder: (ctx) {
      return ListenableBuilder(
        listenable: controller,
        builder: (ctx, _) {
          final cat = controller.activeCat;
          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.84,
            minChildSize: 0.5,
            maxChildSize: 0.94,
            builder: (_, scroll) {
              return Container(
                decoration: const BoxDecoration(
                  color: BrutalColors.bgPitch,
                  border: Border(
                    top: BorderSide(color: BrutalColors.accentMint, width: 3),
                  ),
                ),
                child: ListView(
                  controller: scroll,
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 34),
                  children: [
                    Row(
                      children: [
                        const BrutalBadge(
                          label: 'ISOLATED SANDBOX · com.kinetic.app.demo',
                          backgroundColor: BrutalColors.accentMint,
                          textColor: BrutalColors.pureBlack,
                          borderColor: BrutalColors.pureBlack,
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Navigator.of(ctx).pop(),
                          child: const Icon(
                            Icons.close_rounded,
                            color: BrutalColors.starkWhite,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('DEMO TEST LAB', style: BrutalTypography.display(22)),
                    const SizedBox(height: 4),
                    Text(
                      'Test every KINETIC feature in seconds without touching your main KINETIC app.',
                      style: BrutalTypography.body(
                        12,
                        color: BrutalColors.mutedGray,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 1. FOCUS & TELEMETRY FAST TESTER
                    BrutalCard(
                      borderColor: BrutalColors.accentYellow,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '1 · FOCUS & TELEMETRY TESTER',
                            style: BrutalTypography.mono(
                              11,
                              color: BrutalColors.accentYellow,
                            ),
                          ),
                          const SizedBox(height: 10),
                          BrutalButton(
                            fullWidth: true,
                            backgroundColor: BrutalColors.accentYellow,
                            onPressed: () async {
                              if (controller.cats.isEmpty) {
                                Navigator.of(ctx).pop();
                                final adopted = await showCatAdoptionDialog(
                                  context,
                                  controller,
                                  isFirstFocusSession: true,
                                );
                                if (adopted == null) return;
                              }
                              await controller.demoStartFastFocusSession(
                                seconds: 15,
                              );
                            },
                            child: Text(
                              'START 15-SEC FAST FOCUS SESSION',
                              style: BrutalTypography.mono(
                                11,
                                color: BrutalColors.pureBlack,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: BrutalButton(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 10,
                                  ),
                                  backgroundColor: BrutalColors.accentMint,
                                  onPressed: controller.focusStatus.active
                                      ? controller.demoCompleteActiveFocusNow
                                      : null,
                                  child: Text(
                                    'FINISH TIMER NOW',
                                    style: BrutalTypography.mono(
                                      10,
                                      color: BrutalColors.pureBlack,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: BrutalButton(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 10,
                                  ),
                                  backgroundColor: BrutalColors.surfaceCharcoal,
                                  borderColor: BrutalColors.starkWhite,
                                  onPressed:
                                      controller.demoSimulateDeflectedImpulse,
                                  child: Text(
                                    '+1 DEFLECTED WIN',
                                    style: BrutalTypography.mono(10),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // 2. 3D CAT GROWTH TIME-TRAVEL
                    BrutalCard(
                      borderColor: BrutalColors.accentMint,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cat == null
                                ? '2 · 3D CAT GROWTH (ADOPT A CAT FIRST)'
                                : '2 · 3D CAT TIME-TRAVEL (${cat.name.toUpperCase()} · DAY ${cat.ageDays})',
                            style: BrutalTypography.mono(
                              11,
                              color: BrutalColors.accentMint,
                            ),
                          ),
                          const SizedBox(height: 10),
                          if (cat == null)
                            BrutalButton(
                              fullWidth: true,
                              backgroundColor: BrutalColors.accentMint,
                              onPressed: () {
                                Navigator.of(ctx).pop();
                                showCatAdoptionDialog(context, controller);
                              },
                              child: Text(
                                'ADOPT A DEMO CAT FIRST →',
                                style: BrutalTypography.mono(
                                  11,
                                  color: BrutalColors.pureBlack,
                                ),
                              ),
                            )
                          else ...[
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: const [
                                MapEntry('DAY 1 · NEWBORN', 1),
                                MapEntry('DAY 14 · BABY BLUE', 14),
                                MapEntry('DAY 42 · KITTEN', 42),
                                MapEntry('DAY 84 · JUVENILE', 84),
                                MapEntry('DAY 180 · ADULT', 180),
                              ].map((e) {
                                final active = cat.ageDays == e.value;
                                return GestureDetector(
                                  onTap: () =>
                                      controller.demoSetActiveCatAge(e.value),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: active
                                          ? BrutalColors.accentMint
                                          : BrutalColors.bgPitch,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: active
                                            ? BrutalColors.pureBlack
                                            : BrutalColors.starkWhite,
                                        width: 2,
                                      ),
                                    ),
                                    child: Text(
                                      e.key,
                                      style: BrutalTypography.mono(
                                        9,
                                        color: active
                                            ? BrutalColors.pureBlack
                                            : BrutalColors.starkWhite,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: BrutalButton(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                    backgroundColor: BrutalColors.accentYellow,
                                    onPressed: controller.demoAdvanceCatDay,
                                    child: Text(
                                      '+1 DAY GROWTH',
                                      style: BrutalTypography.mono(
                                        10,
                                        color: BrutalColors.pureBlack,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: BrutalButton(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                    backgroundColor: BrutalColors.accentMint,
                                    onPressed: () =>
                                        controller.demoAddCoins(500),
                                    child: Text(
                                      '+500 DEMO COINS',
                                      style: BrutalTypography.mono(
                                        10,
                                        color: BrutalColors.pureBlack,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // 3. 3D BEHAVIOR OVERRIDE
                    if (cat != null) ...[
                      BrutalCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '3 · FORCE 3D CAT BEHAVIOR (TEST ANIMATIONS)',
                              style: BrutalTypography.mono(11),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                _BehaviorChip(
                                  label: 'AUTO (RANDOM)',
                                  selected:
                                      controller.demoForcedActivity == null,
                                  onTap: () =>
                                      controller.setDemoForcedActivity(null),
                                ),
                                ...[
                                  CatActivity.sitting,
                                  CatActivity.sleeping,
                                  CatActivity.walking,
                                  CatActivity.playing,
                                  CatActivity.zoomies,
                                  CatActivity.grooming,
                                  CatActivity.eating,
                                  CatActivity.drinking,
                                  CatActivity.weak,
                                ].map((act) {
                                  return _BehaviorChip(
                                    label: act.name.toUpperCase(),
                                    selected:
                                        controller.demoForcedActivity == act,
                                    onTap: () =>
                                        controller.setDemoForcedActivity(act),
                                  );
                                }),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],

                    // 4. WEAKNESS, RESCUE WARNING & PENALTY TESTER
                    BrutalCard(
                      borderColor: BrutalColors.dangerRed,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '4 · WEAKNESS, RESCUE & PENALTY TESTER',
                            style: BrutalTypography.mono(
                              11,
                              color: BrutalColors.dangerRed,
                            ),
                          ),
                          const SizedBox(height: 10),
                          BrutalButton(
                            fullWidth: true,
                            backgroundColor: BrutalColors.dangerRed,
                            borderColor: BrutalColors.pureBlack,
                            onPressed: cat != null
                                ? controller.demoTriggerWeakestStageWarning
                                : null,
                            child: Text(
                              'TRIGGER WEAKEST STAGE + RESCUE WARNING',
                              style: BrutalTypography.mono(
                                10,
                                color: BrutalColors.starkWhite,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          BrutalButton(
                            fullWidth: true,
                            backgroundColor: BrutalColors.surfaceCharcoal,
                            borderColor: BrutalColors.dangerRed,
                            onPressed:
                                controller.demoSimulateFullDayPenaltySeal,
                            child: Text(
                              'SIMULATE FULL-DAY TOP-APP PENALTY SEAL',
                              style: BrutalTypography.mono(
                                10,
                                color: BrutalColors.dangerRed,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          BrutalButton(
                            fullWidth: true,
                            backgroundColor: BrutalColors.accentMint,
                            onPressed: controller.demoHealAndResetPenalties,
                            child: Text(
                              'HEAL CAT & CLEAR ALL PENALTIES',
                              style: BrutalTypography.mono(
                                10,
                                color: BrutalColors.pureBlack,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      );
    },
  );
}

class _BehaviorChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _BehaviorChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? BrutalColors.accentYellow : BrutalColors.bgPitch,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: selected ? BrutalColors.pureBlack : BrutalColors.starkWhite,
            width: 1.8,
          ),
        ),
        child: Text(
          label,
          style: BrutalTypography.mono(
            9,
            color: selected ? BrutalColors.pureBlack : BrutalColors.starkWhite,
          ),
        ),
      ),
    );
  }
}
