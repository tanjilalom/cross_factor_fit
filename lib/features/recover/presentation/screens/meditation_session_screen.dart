import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/session_timer.dart';
import '../../../../core/widgets/session_layout.dart';

/// Focus and stress session states from Figma nodes 2219:18696–2219:18787.
class MeditationSessionScreen extends StatefulWidget {
  const MeditationSessionScreen(
      {super.key,
      this.category = 'Focus',
      this.title = 'Focus Reset',
      this.initialMinutes = 3});
  final String category;
  final String title;
  final int initialMinutes;

  @override
  State<MeditationSessionScreen> createState() =>
      _MeditationSessionScreenState();
}

class _MeditationSessionScreenState extends State<MeditationSessionScreen> {
  late final SessionTimer _clock;

  @override
  void initState() {
    super.initState();
    _clock = SessionTimer(seconds: widget.initialMinutes.clamp(1, 60) * 60);
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant MeditationSessionScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialMinutes != widget.initialMinutes ||
        oldWidget.title != widget.title) {
      _clock.reset(seconds: widget.initialMinutes.clamp(1, 60) * 60);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isStress = widget.category.toLowerCase() == 'stress' ||
        widget.title.toLowerCase().contains('anxiety');
    return ListenableBuilder(
      listenable: _clock,
      builder: (context, _) => SessionLayout(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          IconButton.filledTonal(
            tooltip: 'Back',
            onPressed: () =>
                context.canPop() ? context.pop() : context.go('/recover'),
            icon: const AppIcon(Icons.chevron_left),
          ),
          Flexible(
              child: Text(isStress ? 'Stress' : widget.category,
                  style: const TextStyle(
                      fontSize: 14,
                      height: 20 / 14,
                      fontWeight: FontWeight.w500))),
          const SizedBox(width: 48),
        ]),
        const SizedBox(height: 88),
        Semantics(
          label: 'Time remaining',
          child: SizedBox(
            width: 260,
            height: 260,
            child: FittedBox(
                child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                color: const Color(0xFF222222),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3.5),
                boxShadow: [
                  BoxShadow(
                      color: Colors.white.withValues(alpha: .12),
                      blurRadius: 28,
                      spreadRadius: 2)
                ],
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(SessionTimer.format(_clock.remaining),
                          style: const TextStyle(
                              fontSize: 50,
                              height: 1,
                              fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Text(
                          _clock.isComplete
                              ? 'Complete'
                              : _clock.isRunning
                                  ? 'Breathe naturally'
                                  : 'Paused',
                          style: const TextStyle(
                              color: Color(0xFFB0B0B0), fontSize: 14)),
                    ]),
              ),
            )),
          ),
        ),
        const SizedBox(height: 40),
        Text(widget.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 18, height: 26 / 18, fontWeight: FontWeight.w500)),
        const SizedBox(height: 12),
        Text(
            _clock.isComplete
                ? 'Take a moment before continuing your day.'
                : _clock.isRunning
                    ? (isStress
                        ? 'Name what you are feeling.'
                        : 'Stop what you are doing.')
                    : 'Find a comfortable position.',
            textAlign: TextAlign.center),
        const Spacer(flex: 3),
        const SizedBox(height: 24),
        if (!_clock.isRunning && _clock.elapsed == 0) ...[
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            IconButton.outlined(
                tooltip: 'Shorter session',
                onPressed: _clock.duration > 60
                    ? () => _clock.reset(seconds: _clock.duration - 60)
                    : null,
                icon: const AppIcon(Icons.remove)),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text('${_clock.duration ~/ 60} min')),
            IconButton.outlined(
                tooltip: 'Longer session',
                onPressed: _clock.duration < 3600
                    ? () => _clock.reset(seconds: _clock.duration + 60)
                    : null,
                icon: const AppIcon(Icons.add)),
          ]),
          const SizedBox(height: 24),
        ],
        Row(children: [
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
        ]),
      ]),
    );
  }
}
