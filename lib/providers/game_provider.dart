import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameProvider extends ChangeNotifier {
  double _hygiene = 0.5;
  int _coins = 100;
  int _knowledgeLevel = 1;
  bool _hasSpecialSoap = false;
  bool _isShieldUnlocked = false;
  String _equippedOutfit = "basic";
  List<String> _ownedOutfits = ["basic"];

  GameProvider() {
    _loadData();
  }

  // Getters
  double get hygiene => _hygiene;
  int get coins => _coins;
  int get knowledgeLevel => _knowledgeLevel;
  bool get hasSpecialSoap => _hasSpecialSoap;
  bool get isShieldUnlocked => _isShieldUnlocked;
  String get equippedOutfit => _equippedOutfit;
  List<String> get ownedOutfits => _ownedOutfits;
  bool get needsAction => _hygiene < 0.9;

  // Cukup simpan path ke satu file saja
  String get animationPath => "assets/animations/buddy.json";

  void basuhAreaPrivat() {
    double bonus = _hasSpecialSoap ? 0.4 : 0.2;
    _hygiene = (_hygiene + bonus).clamp(0.0, 1.0);
    _coins += 20;
    _saveData();
    notifyListeners();
  }

  void gantiBaju() {
    _hygiene = (_hygiene + 0.3).clamp(0.0, 1.0);
    _coins += 10;
    _saveData();
    notifyListeners();
  }

  void useOutfit(String outfitId) {
    _equippedOutfit = outfitId;
    gantiBaju();
    notifyListeners();
  }

  void tambahPengetahuan() {
    _knowledgeLevel++;
    _coins += 50;
    if (_knowledgeLevel >= 5) _isShieldUnlocked = true;
    _saveData();
    notifyListeners();
  }

  bool buySpecialSoap() {
    if (_coins >= 100 && !_hasSpecialSoap) {
      _coins -= 100;
      _hasSpecialSoap = true;
      _saveData();
      notifyListeners();
      return true;
    }
    return false;
  }

  bool buyOutfit(String outfitId, int price) {
    if (_coins >= price && !_ownedOutfits.contains(outfitId)) {
      _coins -= price;
      _ownedOutfits.add(outfitId);
      _saveData();
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('hygiene', _hygiene);
    await prefs.setInt('coins', _coins);
    await prefs.setInt('knowledge', _knowledgeLevel);
    await prefs.setBool('hasSoap', _hasSpecialSoap);
    await prefs.setBool('shield', _isShieldUnlocked);
    await prefs.setString('equipped', _equippedOutfit);
    await prefs.setStringList('owned', _ownedOutfits);
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    _hygiene = prefs.getDouble('hygiene') ?? 0.5;
    _coins = prefs.getInt('coins') ?? 100;
    _knowledgeLevel = prefs.getInt('knowledge') ?? 1;
    _hasSpecialSoap = prefs.getBool('hasSoap') ?? false;
    _isShieldUnlocked = prefs.getBool('shield') ?? false;
    _equippedOutfit = prefs.getString('equipped') ?? "basic";
    _ownedOutfits = prefs.getStringList('owned') ?? ["basic"];
    notifyListeners();
  }
}