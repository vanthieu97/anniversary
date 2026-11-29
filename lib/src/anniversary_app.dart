import 'package:material_ui/material_ui.dart';

import 'anniversary_page.dart';
import 'anniversary_store.dart';
import 'anniversary_theme.dart';
import 'theme_settings.dart';

class AnniversaryApp extends StatefulWidget {
  const AnniversaryApp({super.key});

  @override
  State<AnniversaryApp> createState() => _AnniversaryAppState();
}

class _AnniversaryAppState extends State<AnniversaryApp> {
  AnniversaryStore? _store;
  ThemeMode _themeMode = ThemeMode.system;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    try {
      final store = await AnniversaryStore.open();
      final mode = themeModeFromName(await store.setting('theme_mode'));
      if (!mounted) {
        return;
      }
      setState(() {
        _store = store;
        _themeMode = mode;
      });
    } catch (error) {
      if (mounted) {
        setState(() => _error = error);
      }
    }
  }

  Future<void> _setThemeMode(ThemeMode mode) async {
    setState(() => _themeMode = mode);
    await _store?.setSetting('theme_mode', mode.name);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kỷ niệm',
      locale: const Locale('vi'),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('vi'), Locale('en')],
      theme: anniversaryTheme(),
      darkTheme: anniversaryDarkTheme(),
      themeMode: _themeMode,
      home: _home(),
    );
  }

  Widget _home() {
    final error = _error;
    final store = _store;
    if (error != null) {
      return Scaffold(body: Center(child: Text('Mở sổ không được: $error')));
    }
    if (store == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Builder(
      builder: (context) {
        return AnniversaryPage(
          load: store.anniversaries,
          save: store.saveAnniversary,
          remove: store.deleteAnniversary,
          onOpenSettings: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) {
                  return ThemeSettingsPage(
                    themeMode: _themeMode,
                    onThemeMode: _setThemeMode,
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
