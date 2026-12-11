import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/session_timer.dart';
import '../../../../core/widgets/session_layout.dart';

/// Ready and active box breathing states from Figma 2219:18870 / 2219:18909.
class BreathingSessionScreen extends StatefulWidget {
  const BreathingSessionScreen({super.key, this.title = 'Box Breathing'});
  final String title;
  @override
  State<BreathingSessionScreen> createState() => _BreathingSessionScreenState();
}

class _BreathingSessionScreenState extends State<BreathingSessionScreen> {
  final _clock = SessionTimer(seconds: 180);
  static const _phases = ['Inhale', 'Hold', 'Exhale', 'Hold'];

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: _clock,
        builder: (context, _) {
          final phase = (_clock.elapsed ~/ 4) % 4;
          final expanded = _clock.isRunning && (phase == 0 || phase == 1);
          return SessionLayout(children: [
            SizedBox(
                height: 44,
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                          tooltip: 'Close breathing session',
                          onPressed: () => context.canPop()
                              ? context.pop()
                              : context.go('/recover'),
                          icon: const AppIcon(Icons.close)),
                      Flexible(
                          child: Text(widget.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 14,
                                  height: 20 / 14,
                                  fontWeight: FontWeight.w500))),
                      const SizedBox(width: 48),
                    ])),
            const SizedBox(height: 108),
            Semantics(
                label: 'Start breathing',
                button: true,
                child: GestureDetector(
                    key: const ValueKey('breathing-circle'),
                    onTap: _clock.toggle,
                    child: SizedBox(
                        height: 280,
                        child: FittedBox(
                            child: SizedBox(
                          width: 280,
                          height: 280,
                          child: Stack(alignment: Alignment.center, children: [
                            for (final size in [280.0, 232.0])
                              Container(
                                  width: size,
                                  height: size,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          color: const Color(0xFF333333)))),
                            AnimatedContainer(
                                duration: const Duration(seconds: 4),
                                width: expanded ? 232 : 154,
                                height: expanded ? 232 : 154,
                                decoration: const BoxDecoration(
                                    color: Color(0xFF8C8C8C),
                                    shape: BoxShape.circle)),
                            AnimatedContainer(
                              duration: const Duration(seconds: 4),
                              width: expanded ? 142 : 94,
                              height: expanded ? 142 : 94,
                              decoration: const BoxDecoration(
                                  color: Colors.white, shape: BoxShape.circle),
                              child: Center(
                                  child: _clock.isRunning
                                      ? Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                              Text(_phases[phase],
                                                  style: const TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                              Text('${4 - _clock.elapsed % 4}',
                                                  style: const TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 48,
                                                      fontWeight:
                                                          FontWeight.w700)),
                                            ])
                                      : Text(
                                          _clock.isComplete
                                              ? 'Complete'
                                              : _clock.elapsed > 0
                                                  ? 'Paused'
                                                  : 'Ready',
                                          style: const TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600))),
                            ),
                          ]),
                        ))))),
            const Spacer(),
            Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (int i = 0; i < _phases.length; i++)
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                            color: _clock.isRunning && phase == i
                                ? Colors.white
                                : const Color(0xFF222222),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFF3A3A3A))),
                        child: Text('${_phases[i]} 4',
                            style: TextStyle(
                                fontSize: 12,
                                height: 1.5,
                                color: _clock.isRunning && phase == i
                                    ? Colors.black
                                    : Colors.white))),
                ]),
            const SizedBox(height: 24),
            if (!_clock.isRunning && _clock.elapsed == 0)
              Container(
                height: 54,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: const Color(0x408D8D8D))),
                child: Row(children: [
                  for (final minutes in [1, 3, 5, 10])
                    Expanded(
                        child: GestureDetector(
                            onTap: () => _clock.reset(seconds: minutes * 60),
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: _clock.duration == minutes * 60
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(50)),
                              child: Text('$minutes min',
                                  style: TextStyle(
                                      fontSize: 14,
                                      height: 20 / 14,
                                      fontWeight: FontWeight.w500,
                                      color: _clock.duration == minutes * 60
                                          ? Colors.black
                                          : Colors.white)),
                            ))),
                ]),
              )
            else ...[
              LinearProgressIndicator(
                  value: _clock.elapsed / _clock.duration,
                  color: Colors.white,
                  backgroundColor: const Color(0xFF2E2E2E)),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(SessionTimer.format(_clock.elapsed)),
                Text(SessionTimer.format(_clock.duration)),
              ]),
            ],
            const SizedBox(height: 20),
            Visibility(
                visible: _clock.isRunning || _clock.elapsed > 0,
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                child: Row(children: [
                  if (_clock.elapsed > 0 || _clock.isRunning) ...[
                    IconButton.outlined(
                        tooltip: 'Reset session',
                        onPressed: _clock.reset,
                        icon: const AppIcon(Icons.refresh_rounded)),
                    const SizedBox(width: 14),
                  ],
                  Expanded(
                      child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                    onPressed: _clock.toggle,
                    icon: AppIcon(_clock.isRunning
                        ? Icons.pause_rounded
                        : Icons.play_arrow_outlined),
                    label: Text(_clock.isRunning
                        ? 'Pause'
                        : _clock.isComplete
                            ? 'Start again'
                            : _clock.elapsed > 0
                                ? 'Resume'
                                : 'Start'),
                  )),
                ])),
          ]);
        },
      );
}
