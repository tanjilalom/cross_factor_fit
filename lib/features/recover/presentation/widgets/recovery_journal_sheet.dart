import '../../../../core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

class RecoveryReflection {
  const RecoveryReflection({this.reflection = '', this.gratitude = ''});
  final String reflection;
  final String gratitude;
}

/// The journal entry opened from the recovery check-in card.
class RecoveryJournalSheet extends StatefulWidget {
  const RecoveryJournalSheet({super.key, required this.entry});
  final RecoveryReflection entry;

  static Future<RecoveryReflection?> show(
    BuildContext context,
    RecoveryReflection entry,
  ) =>
      showModalBottomSheet<RecoveryReflection>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        useRootNavigator: true,
        showDragHandle: true,
        backgroundColor: const Color(0xFF181818),
        builder: (context) => RecoveryJournalSheet(entry: entry),
      );

  @override
  State<RecoveryJournalSheet> createState() => _RecoveryJournalSheetState();
}

class _RecoveryJournalSheetState extends State<RecoveryJournalSheet> {
  late final _reflection = TextEditingController(text: widget.entry.reflection);
  late final _gratitude = TextEditingController(text: widget.entry.gratitude);

  @override
  void dispose() {
    _reflection.dispose();
    _gratitude.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const Expanded(
                      child: Text('Daily reflection',
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.w700))),
                  IconButton(
                      tooltip: 'Close reflection',
                      onPressed: () => Navigator.pop(context),
                      icon: const AppIcon(Icons.close)),
                ]),
                const SizedBox(height: 16),
                TextField(
                    controller: _reflection,
                    minLines: 3,
                    maxLines: 5,
                    decoration: const InputDecoration(
                        labelText: 'How are you feeling?',
                        hintText: 'Take a moment to reflect on your day.',
                        border: OutlineInputBorder())),
                const SizedBox(height: 20),
                TextField(
                    controller: _gratitude,
                    minLines: 2,
                    maxLines: 4,
                    decoration: const InputDecoration(
                        labelText: 'What are you grateful for?',
                        border: OutlineInputBorder())),
                const SizedBox(height: 12),
                const Text('Your reflection is kept for this session.',
                    style: TextStyle(color: Color(0xFFAAAAAA))),
                const SizedBox(height: 20),
                SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(
                          context,
                          RecoveryReflection(
                              reflection: _reflection.text.trim(),
                              gratitude: _gratitude.text.trim())),
                      child: const Text('Save reflection'),
                    )),
              ],
            ),
          ),
        ),
      );
}
