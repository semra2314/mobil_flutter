import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/proverb.dart';

class ProverbService with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  List<Proverb> _proverbs = [];
  Proverb? _dailyProverb;
  List<Proverb> _searchResults = [];
  bool _isLoading = false;

  List<Proverb> get proverbs => _proverbs;
  Proverb? get dailyProverb => _dailyProverb;
  List<Proverb> get searchResults => _searchResults;
  bool get isLoading => _isLoading;

  ProverbService() {
    loadProverbs();
    loadDailyProverb();
  }

  Future<void> loadProverbs() async {
    _isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore.collection('proverbs').get();
      _proverbs = snapshot.docs
          .map((doc) => Proverb.fromJson(doc.data()))
          .toList();
    } catch (e) {
      debugPrint('Error loading proverbs: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadDailyProverb() async {
    try {
      final today = DateTime.now();
      final dateString = '${today.year}-${today.month}-${today.day}';
      
      final doc = await _firestore
          .collection('daily_proverb')
          .doc(dateString)
          .get();

      if (doc.exists) {
        final proverbId = doc.data()?['proverb_id'] as int;
        _dailyProverb = _proverbs.firstWhere(
          (p) => p.id == proverbId,
          orElse: () => _proverbs.isNotEmpty ? _proverbs.first : _getRandomProverb(),
        );
      } else {
        _dailyProverb = _getRandomProverb();
      }
    } catch (e) {
      debugPrint('Error loading daily proverb: $e');
      _dailyProverb = _getRandomProverb();
    }
    notifyListeners();
  }

  Proverb _getRandomProverb() {
    if (_proverbs.isEmpty) {
      return Proverb(
        id: 0,
        type: 'Atasözü',
        title: 'Ağaç yaşken eğilir.',
        meaning: 'İnsanlar küçük yaşta kolayca eğitilirler.',
        exampleSentence: 'Çocuğuna yabancı dili şimdi öğretmelisin, sonuçta ağaç yaşken eğilir.',
        themeTags: ['eğitim', 'aile', 'gençlik'],
        createdAt: DateTime.now(),
      );
    }
    final random = DateTime.now().millisecondsSinceEpoch % _proverbs.length;
    return _proverbs[random];
  }

  Future<void> searchProverbs(String query) async {
    _isLoading = true;
    notifyListeners();

    try {
      final lowerQuery = query.toLowerCase();
      _searchResults = _proverbs.where((proverb) {
        return proverb.title.toLowerCase().contains(lowerQuery) ||
               proverb.meaning.toLowerCase().contains(lowerQuery) ||
               proverb.exampleSentence.toLowerCase().contains(lowerQuery);
      }).toList();
    } catch (e) {
      debugPrint('Error searching proverbs: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> filterByType(String type) async {
    _isLoading = true;
    notifyListeners();

    try {
      _searchResults = _proverbs.where((proverb) => proverb.type == type).toList();
    } catch (e) {
      debugPrint('Error filtering by type: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> filterByTheme(String theme) async {
    _isLoading = true;
    notifyListeners();

    try {
      _searchResults = _proverbs.where((proverb) => 
        proverb.themeTags.contains(theme.toLowerCase())
      ).toList();
    } catch (e) {
      debugPrint('Error filtering by theme: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearSearch() {
    _searchResults = [];
    notifyListeners();
  }

  Future<void> refreshDailyProverb() async {
    await loadDailyProverb();
  }
}