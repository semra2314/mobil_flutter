import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/theme.dart';

class ThemeService with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  List<AppTheme> _themes = [];
  AppTheme? _selectedTheme;
  ThemeMode _themeMode = ThemeMode.system;
  bool _isLoading = false;

  List<AppTheme> get themes => _themes;
  AppTheme? get selectedTheme => _selectedTheme;
  ThemeMode get themeMode => _themeMode;
  bool get isLoading => _isLoading;

  static const String _selectedThemeKey = 'selected_theme';
  static const String _themeModeKey = 'theme_mode';

  ThemeService() {
    loadThemeMode();
    loadThemes();
    loadSelectedTheme();
  }

  Future<void> loadThemes() async {
    _isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore.collection('themes').get();
      _themes = snapshot.docs
          .map((doc) => AppTheme.fromJson(doc.data()))
          .toList();
      
      // Add default themes if Firestore is empty
      if (_themes.isEmpty) {
        _themes = _getDefaultThemes();
      }
    } catch (e) {
      debugPrint('Error loading themes: $e');
      _themes = _getDefaultThemes();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<AppTheme> _getDefaultThemes() {
    return [
      AppTheme(
        id: 'minimalist_white',
        name: 'Minimalist Beyaz',
        previewImageUrl: '',
        isPremium: false,
        colors: ThemeColors(
          background: '#FFFFFF',
          text: '#000000',
          accent: '#3B82F6',
        ),
        fontFamily: 'SFProDisplay',
        layoutStyle: 'centered',
      ),
      AppTheme(
        id: 'neon_cyberpunk',
        name: 'Neon Cyberpunk',
        previewImageUrl: '',
        isPremium: true,
        colors: ThemeColors(
          background: '#0F0F23',
          text: '#00FF9F',
          accent: '#FF00FF',
        ),
        fontFamily: 'SFProDisplay',
        layoutStyle: 'centered',
      ),
      AppTheme(
        id: 'retro_vintage',
        name: 'Retro Vintage',
        previewImageUrl: '',
        isPremium: true,
        colors: ThemeColors(
          background: '#F5E6D3',
          text: '#8B4513',
          accent: '#D2691E',
        ),
        fontFamily: 'SFProDisplay',
        layoutStyle: 'centered',
      ),
      AppTheme(
        id: 'handwritten_elegant',
        name: 'El Yazması',
        previewImageUrl: '',
        isPremium: true,
        colors: ThemeColors(
          background: '#FFF8F0',
          text: '#4A4A4A',
          accent: '#C9A87C',
        ),
        fontFamily: 'SFProDisplay',
        layoutStyle: 'centered',
      ),
      AppTheme(
        id: 'y2k_aesthetic',
        name: 'Y2K Aesthetic',
        previewImageUrl: '',
        isPremium: true,
        colors: ThemeColors(
          background: '#E0E5FF',
          text: '#6B4C9A',
          accent: '#FF69B4',
        ),
        fontFamily: 'SFProDisplay',
        layoutStyle: 'centered',
      ),
    ];
  }

  Future<void> loadSelectedTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeId = prefs.getString(_selectedThemeKey);
      
      if (themeId != null) {
        _selectedTheme = _themes.firstWhere(
          (theme) => theme.id == themeId,
          orElse: () => _themes.first,
        );
      } else {
        _selectedTheme = _themes.first;
      }
    } catch (e) {
      debugPrint('Error loading selected theme: $e');
      _selectedTheme = _themes.isNotEmpty ? _themes.first : null;
    }
    notifyListeners();
  }

  Future<void> loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeModeIndex = prefs.getInt(_themeModeKey) ?? 0;
      _themeMode = ThemeMode.values[themeModeIndex];
    } catch (e) {
      debugPrint('Error loading theme mode: $e');
    }
    notifyListeners();
  }

  Future<void> selectTheme(AppTheme theme) async {
    _selectedTheme = theme;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_selectedThemeKey, theme.id);
    } catch (e) {
      debugPrint('Error saving selected theme: $e');
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_themeModeKey, mode.index);
    } catch (e) {
      debugPrint('Error saving theme mode: $e');
    }
  }

  List<AppTheme> getFreeThemes() {
    return _themes.where((theme) => !theme.isPremium).toList();
  }

  List<AppTheme> getPremiumThemes() {
    return _themes.where((theme) => theme.isPremium).toList();
  }
}