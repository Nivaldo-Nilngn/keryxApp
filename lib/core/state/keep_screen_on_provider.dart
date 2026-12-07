import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:keryx_app/core/state/font_state.dart';

/// Controla a preferência global de manter a tela do dispositivo sempre ligada
/// em todo o aplicativo, além de coordenar escopos individuais de telas
/// (ex.: Leitura da Bíblia, Leitor de PDF).
class KeepScreenOnNotifier extends StateNotifier<bool> {
  final SharedPreferences? _prefs;
  static const String _prefKey = 'app_keep_screen_on';
  static bool _globalEnabled = false;
  static final Map<String, int> _activeScopes = {};

  KeepScreenOnNotifier(this._prefs) : super(_loadInitial(_prefs)) {
    _globalEnabled = state;
    syncWakelock();
  }

  static bool _loadInitial(SharedPreferences? prefs) {
    return prefs?.getBool(_prefKey) ?? false;
  }

  /// Mantém o wakelock ativo se a opção global estiver ligada OU se houver
  /// pelo menos uma tela individual com wakelock ativo.
  static Future<void> syncWakelock() async {
    try {
      await WakelockPlus.toggle(
        enable: _globalEnabled || _activeScopes.isNotEmpty,
      );
    } catch (_) {}
  }

  /// Ativa um escopo individual (ex.: 'pdf', 'bible_reading') enquanto a tela
  /// estiver aberta.
  static Future<void> acquireScope(String scope) async {
    _activeScopes[scope] = (_activeScopes[scope] ?? 0) + 1;
    await syncWakelock();
  }

  /// Libera um escopo individual ao sair da tela.
  static Future<void> releaseScope(String scope) async {
    final current = _activeScopes[scope] ?? 0;
    if (current <= 1) {
      _activeScopes.remove(scope);
    } else {
      _activeScopes[scope] = current - 1;
    }
    await syncWakelock();
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    _globalEnabled = enabled;
    await syncWakelock();
    try {
      final prefs = _prefs ?? await SharedPreferences.getInstance();
      await prefs.setBool(_prefKey, enabled);
    } catch (_) {}
  }
}

/// Preferência global (Configurações do Sistema): vale para todo o app.
final keepScreenOnProvider = StateNotifierProvider<KeepScreenOnNotifier, bool>((ref) {
  try {
    final prefs = ref.watch(sharedPreferencesProvider);
    return KeepScreenOnNotifier(prefs);
  } catch (_) {
    return KeepScreenOnNotifier(null);
  }
});

/// Preferência individual da tela de Leitura da Bíblia:
/// mantém a tela ligada apenas enquanto o usuário estiver lendo a Bíblia.
class BibleKeepScreenOnNotifier extends StateNotifier<bool> {
  final SharedPreferences? _prefs;
  static const String _prefKey = 'bible_keep_screen_on';

  BibleKeepScreenOnNotifier(this._prefs) : super(_loadInitial(_prefs));

  static bool _loadInitial(SharedPreferences? prefs) {
    return prefs?.getBool(_prefKey) ?? false;
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    try {
      final prefs = _prefs ?? await SharedPreferences.getInstance();
      await prefs.setBool(_prefKey, enabled);
    } catch (_) {}
  }
}

final bibleKeepScreenOnProvider =
    StateNotifierProvider<BibleKeepScreenOnNotifier, bool>((ref) {
  try {
    final prefs = ref.watch(sharedPreferencesProvider);
    return BibleKeepScreenOnNotifier(prefs);
  } catch (_) {
    return BibleKeepScreenOnNotifier(null);
  }
});
