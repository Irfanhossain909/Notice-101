import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persistent local storage service backed by [SharedPreferences].
class LocalStorageService extends GetxService {
  LocalStorageService({SharedPreferences? prefs}) : _prefs = prefs;

  static const String _readIdsKey = 'notice_read_ids';
  static const String _unreadOverrideIdsKey = 'notice_unread_override_ids';
  static const String _themeModeKey = 'app_theme_mode';
  static const String _localeKey = 'app_locale';

  SharedPreferences? _prefs;

  Future<LocalStorageService> init() async {
    _prefs ??= await SharedPreferences.getInstance();
    return this;
  }

  Set<String> getReadIds() {
    final list = _prefs?.getStringList(_readIdsKey) ?? const <String>[];
    return list.toSet();
  }

  Set<String> getUnreadOverrideIds() {
    final list =
        _prefs?.getStringList(_unreadOverrideIdsKey) ?? const <String>[];
    return list.toSet();
  }

  Future<void> markAsRead(String id) async {
    final readIds = getReadIds()..add(id);
    final unreadIds = getUnreadOverrideIds()..remove(id);
    await _prefs?.setStringList(_readIdsKey, readIds.toList());
    await _prefs?.setStringList(_unreadOverrideIdsKey, unreadIds.toList());
  }

  Future<void> markAsUnread(String id) async {
    final readIds = getReadIds()..remove(id);
    final unreadIds = getUnreadOverrideIds()..add(id);
    await _prefs?.setStringList(_readIdsKey, readIds.toList());
    await _prefs?.setStringList(_unreadOverrideIdsKey, unreadIds.toList());
  }

  Future<void> markAllAsRead(Iterable<String> ids) async {
    final readIds = getReadIds()..addAll(ids);
    final unreadIds = getUnreadOverrideIds()..removeAll(ids);
    await _prefs?.setStringList(_readIdsKey, readIds.toList());
    await _prefs?.setStringList(_unreadOverrideIdsKey, unreadIds.toList());
  }

  Future<void> restoreSnapshot({
    required Set<String> readIds,
    required Set<String> unreadOverrideIds,
  }) async {
    await _prefs?.setStringList(_readIdsKey, readIds.toList());
    await _prefs?.setStringList(
      _unreadOverrideIdsKey,
      unreadOverrideIds.toList(),
    );
  }

  String getThemeMode() => _prefs?.getString(_themeModeKey) ?? 'light';

  Future<void> setThemeMode(String mode) async {
    await _prefs?.setString(_themeModeKey, mode);
  }

  String getLocaleCode() => _prefs?.getString(_localeKey) ?? 'en';

  Future<void> setLocaleCode(String code) async {
    await _prefs?.setString(_localeKey, code);
  }
}
