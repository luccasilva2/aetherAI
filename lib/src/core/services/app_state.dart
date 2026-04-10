import 'package:flutter/foundation.dart';

class AppState {
  // Singleton pattern for the global state for MVP
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal();

  // true = offline (Gemma), false = online (Gemini)
  final ValueNotifier<bool> isOfflineMode = ValueNotifier<bool>(false);
}

final appState = AppState();
