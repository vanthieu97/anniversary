import 'package:material_ui/material_ui.dart';

class ThemeSettingsPage extends StatefulWidget {
  const ThemeSettingsPage({
    super.key,
    required this.themeMode,
    required this.onThemeMode,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeMode;

  @override
  State<ThemeSettingsPage> createState() => _ThemeSettingsPageState();
}

class _ThemeSettingsPageState extends State<ThemeSettingsPage> {
  late ThemeMode _mode;

  @override
  void initState() {
    super.initState();
    _mode = widget.themeMode;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text('Giao diện', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ThemeModePicker(
            themeMode: _mode,
            onThemeMode: (mode) {
              setState(() => _mode = mode);
              widget.onThemeMode(mode);
            },
          ),
        ],
      ),
    );
  }
}

class ThemeModePicker extends StatelessWidget {
  const ThemeModePicker({
    super.key,
    required this.themeMode,
    required this.onThemeMode,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeMode;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<ThemeMode>(
      showSelectedIcon: false,
      segments: const [
        ButtonSegment(value: ThemeMode.light, label: Text('Sáng')),
        ButtonSegment(value: ThemeMode.dark, label: Text('Tối')),
        ButtonSegment(value: ThemeMode.system, label: Text('Theo máy')),
      ],
      selected: {themeMode},
      onSelectionChanged: (selection) => onThemeMode(selection.first),
    );
  }
}
