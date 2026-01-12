import 'package:flutter/material.dart';

/// SIDE App Color System - Premium Luxury Design
/// Strict implementation of brand identity colors
class SideColors {
  // Private constructor to prevent instantiation
  SideColors._();

  // Primary Colors
  /// Deep Navy - Global Background & Dark Elements
  static const Color primary = Color(0xFF001E28);
  
  /// Golden Bronze - Primary Buttons & Accents
  static const Color secondary = Color(0xFFB48C69);
  
  /// Soft Cream - Primary Surfaces & Cards
  static const Color cream = Color(0xFFE5CDAF);
  
  /// Warm Beige - Secondary Text & Accents
  static const Color accent = Color(0xFFDCB98C);

  // Additional Colors
  /// Pure White - Titles on dark backgrounds
  static const Color white = Color(0xFFFFFFFF);
  
  /// Text on cream surfaces
  static const Color textOnCream = Color(0xFF001E28);
  
  /// Secondary text color
  static const Color textSecondary = Color(0xFFDCB98C);
  
  /// Error/Logout color
  static const Color error = Color(0xFFDC3545);
  
  /// Success color
  static const Color success = Color(0xFF28A745);
  
  /// Input field background
  static const Color inputBackground = Color(0xFFF5E6D3);
  
  /// Input field border
  static const Color inputBorder = Color(0xFFD4C4B0);
  
  /// Disabled state
  static const Color disabled = Color(0xFFA0A0A0);
  
  /// Transparent
  static const Color transparent = Colors.transparent;

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primary, Color(0xFF002D3D)],
  );

  static const LinearGradient creamGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [cream, Color(0xFFD9C19E)],
  );

  // Shadow colors
  static Color shadowColor = primary.withValues(alpha: 0.2);
  static Color lightShadow = Colors.black.withValues(alpha: 0.1);
}
