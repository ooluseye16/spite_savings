import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/annoyance.dart';

class StorageService {
  static const String _annoyancesKey = 'annoyances';

  Future<List<Annoyance>> getAnnoyances() async {
    final prefs = await SharedPreferences.getInstance();
    final String? annoyancesJson = prefs.getString(_annoyancesKey);

    if (annoyancesJson == null) {
      return [];
    }

    final List<dynamic> decoded = jsonDecode(annoyancesJson);
    return decoded.map((json) => Annoyance.fromJson(json)).toList();
  }

  Future<void> saveAnnoyance(Annoyance annoyance) async {
    final annoyances = await getAnnoyances();
    annoyances.insert(0, annoyance); // Add to beginning
    await _saveAnnoyances(annoyances);
  }

  Future<void> deleteAnnoyance(String id) async {
    final annoyances = await getAnnoyances();
    annoyances.removeWhere((a) => a.id == id);
    await _saveAnnoyances(annoyances);
  }

  Future<void> _saveAnnoyances(List<Annoyance> annoyances) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(
      annoyances.map((a) => a.toJson()).toList(),
    );
    await prefs.setString(_annoyancesKey, encoded);
  }

  Future<double> getTotalSpiteFund() async {
    final annoyances = await getAnnoyances();
    return annoyances.fold<double>(0.0, (sum, a) => sum + a.amount);
  }

  Future<Map<String, double>> getTopAnnoyances() async {
    final annoyances = await getAnnoyances();
    final Map<String, double> totals = {};

    for (var annoyance in annoyances) {
      totals[annoyance.source] =
          (totals[annoyance.source] ?? 0) + annoyance.amount;
    }

    // Sort by value descending
    final sorted = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Map.fromEntries(sorted.take(5));
  }
}
