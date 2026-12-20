import 'package:material_ui/material_ui.dart';

void main() => runApp(MaterialApp(home: Scaffold(body: EmptyPanel(
  message: 'No favorites yet', label: 'Browse',
  onRetry: () => debugPrint('Browse selected'),
))));

class EmptyPanel extends StatelessWidget {
  final String message;
  final String label;
  final VoidCallback? onRetry;
  const EmptyPanel({super.key, required this.message, required this.label, this.onRetry});
  @override
  Widget build(BuildContext context) => Center(child: SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Semantics(liveRegion: true, child: Text(message, textAlign: TextAlign.center)),
      const SizedBox(height: 12),
      FilledButton(onPressed: onRetry, child: Text(label)),
    ]),
  ));
}
