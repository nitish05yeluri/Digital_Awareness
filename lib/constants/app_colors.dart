import 'package:flutter/material.dart';

/// Kisan Mitra — Central Color Palette
/// Nature-Inspired: Forest Green, Warm Gold, Cream, White
class AppColors {
  AppColors._(); // prevent instantiation

  // ── Brand ──────────────────────────────────────────────────────────────
  static const Color primary    = Color(0xFF2D6A2D); // Deep forest green
  static const Color secondary  = Color(0xFFC8963E); // Warm harvest gold
  static const Color accent     = Color(0xFF4CAF50); // Lighter fresh green

  // ── Backgrounds ────────────────────────────────────────────────────────
  static const Color background = Color(0xFFF5F0E8); // Outdoor cream
  static const Color surface    = Color(0xFFFFFFFF); // Card white
  static const Color cardShadow = Color(0xFFD9D3C7); // Subtle shadow tint

  // ── AppBar / Navigation ────────────────────────────────────────────────
  static const Color appBarBg   = Color(0xFF2D6A2D);
  static const Color appBarFg   = Color(0xFFFFFFFF);
  static const Color navBarBg   = Color(0xFFFFFFFF);
  static const Color navActive  = Color(0xFF2D6A2D);
  static const Color navInactive = Color(0xFF9E9E9E);

  // ── Functional ─────────────────────────────────────────────────────────
  static const Color success    = Color(0xFF388E3C);
  static const Color error      = Color(0xFFD32F2F);
  static const Color warning    = Color(0xFFF57C00);
  static const Color info       = Color(0xFF1976D2);

  // ── Text ───────────────────────────────────────────────────────────────
  static const Color textPrimary   = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textHint      = Color(0xFFAAAAAA);

  // ── Borders & Dividers ─────────────────────────────────────────────────
  static const Color border    = Color(0xFFE0DDD6);
  static const Color divider   = Color(0xFFF0EDE6);

  // ── Icon Tints (for Quick Action cards) ────────────────────────────────
  static const Color iconGreen  = Color(0xFF2D6A2D);
  static const Color iconGold   = Color(0xFFC8963E);
  static const Color iconBlue   = Color(0xFF1976D2);
  static const Color iconOrange = Color(0xFFE64A19);
}
