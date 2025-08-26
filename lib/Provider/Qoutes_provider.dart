import 'dart:convert';
import 'dart:math';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:qoutes_inspiration_app/Data/Data.dart';
import 'package:qoutes_inspiration_app/Model/Qoutes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

class QuoteProvider extends ChangeNotifier {
  Quote? _currentQuote;
  String _selectedCategory = 'All';
  List<Quote> _favorites = [];
  bool _isLoading = false;
  static const String _favoritesKey = 'favorites';

  Quote? get currentQuote => _currentQuote;
  String get selectedCategory => _selectedCategory;
  List<Quote> get favorites => _favorites;
  bool get isLoading => _isLoading;

  QuoteProvider() {
    _loadFavorites();
    getRandomQuote();
  }

  // ✅ All available quotes (direct from Data)
  List<Quote> get allQuotes => QuotesData.allQuotes;

  get quotes => null;

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void getRandomQuote() async {
    setLoading(true);

    // Simulate loading delay for better UX
    await Future.delayed(const Duration(milliseconds: 500));

    List<Quote> quotesToChooseFrom;

    if (_selectedCategory == 'All') {
      quotesToChooseFrom = QuotesData.allQuotes;
    } else {
      quotesToChooseFrom = QuotesData.getQuotesByCategory(_selectedCategory);
    }

    if (quotesToChooseFrom.isNotEmpty) {
      final random = Random();
      _currentQuote =
          quotesToChooseFrom[random.nextInt(quotesToChooseFrom.length)];
    }

    setLoading(false);
  }

  void setCategory(String category) {
    _selectedCategory = category;
    getRandomQuote();
  }

  bool isFavorite(Quote quote) {
    return _favorites.contains(quote);
  }

  void toggleFavorite(Quote quote) async {
    if (_favorites.contains(quote)) {
      _favorites.remove(quote);
    } else {
      _favorites.add(quote);
    }
    notifyListeners();
    await _saveFavorites();
  }

  void shareQuote() {
    if (_currentQuote != null) {
      Share.share(
        '"${_currentQuote!.text}" - ${_currentQuote!.author}',
        subject: 'Inspiring Quote',
      );
    }
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList(_favoritesKey) ?? [];
    _favorites =
        favoritesJson.map((json) => Quote.fromJson(jsonDecode(json))).toList();
    notifyListeners();
  }

  Future<void> downloadQuote(BuildContext context) async {
    if (_currentQuote == null) return;

    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File(
          '${directory.path}/quote_${DateTime.now().millisecondsSinceEpoch}.txt');

      final content =
          '"${_currentQuote!.text}"\n\n— ${_currentQuote!.author}\n\nCategory: ${_currentQuote!.category}';
      await file.writeAsString(content);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Quote saved to ${file.path}'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to save quote'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson =
        _favorites.map((quote) => jsonEncode(quote.toJson())).toList();
    await prefs.setStringList(_favoritesKey, favoritesJson);
  }

  // ✅ FIXED: This will never return null
  List<Quote> getQuotesByCategory(String category) {
    if (category == 'All') {
      return QuotesData.allQuotes;
    }
    return QuotesData.getQuotesByCategory(category) ?? [];
  }

  void saveQuoteAsImage(BuildContext context, Container container) {}
}
