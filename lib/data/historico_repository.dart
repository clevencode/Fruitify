import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/revisao_semanal.dart';

const _keyHistorico = 'frutos_historico';

/// Repositório para persistir e carregar o histórico (SharedPreferences).
/// Funciona em Android e Web.
class HistoricoRepository {
  HistoricoRepository._();
  static final HistoricoRepository instance = HistoricoRepository._();

  Future<List<RevisaoSemanal>> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_keyHistorico);
    if (jsonStr == null || jsonStr.isEmpty) return [];
    try {
      final list = jsonDecode(jsonStr) as List;
      return list
          .map((e) => RevisaoSemanal.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> salvar(List<RevisaoSemanal> historico) async {
    final prefs = await SharedPreferences.getInstance();
    final list = historico.map((r) => r.toJson()).toList();
    await prefs.setString(_keyHistorico, jsonEncode(list));
  }
}
