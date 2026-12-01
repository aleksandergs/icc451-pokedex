import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../pokemon/domain/catalog_filter.dart';
import '../domain/view_mode.dart';

/// Preferencias del usuario persistidas con `shared_preferences`.
class PreferencesStore {
  PreferencesStore(this._prefs);

  final SharedPreferences _prefs;

  static const String _kThemeMode = 'pref_theme_mode';
  static const String _kLanguage = 'pref_language';
  static const String _kFilter = 'pref_catalog_filter';
  static const String _kViewMode = 'pref_catalog_view';
  static const String _kSimulateOutage = 'pref_simulate_outage';

  static Future<PreferencesStore> load() async =>
      PreferencesStore(await SharedPreferences.getInstance());

  ThemeMode get themeMode => ThemeMode.values.firstWhere(
    (ThemeMode mode) => mode.name == _prefs.getString(_kThemeMode),
    orElse: () => ThemeMode.system,
  );

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(_kThemeMode, mode.name);

  String get languageCode => _prefs.getString(_kLanguage) ?? 'es';

  Future<void> setLanguageCode(String code) =>
      _prefs.setString(_kLanguage, code);

  CatalogFilter get catalogFilter =>
      CatalogFilter.decode(_prefs.getString(_kFilter)) ?? const CatalogFilter();

  Future<void> setCatalogFilter(CatalogFilter filter) =>
      _prefs.setString(_kFilter, filter.encode());

  ViewMode get viewMode => ViewMode.values.firstWhere(
    (ViewMode mode) => mode.name == _prefs.getString(_kViewMode),
    orElse: () => ViewMode.grid,
  );

  Future<void> setViewMode(ViewMode mode) =>
      _prefs.setString(_kViewMode, mode.name);

  bool get simulateOutage => _prefs.getBool(_kSimulateOutage) ?? false;

  Future<void> setSimulateOutage(bool value) =>
      _prefs.setBool(_kSimulateOutage, value);
}
