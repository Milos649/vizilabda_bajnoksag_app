import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  // Brand: MVLSZ jellegu sotetkek, fo navigaciohoz es kiemelt elemekhez.
  static const Color primary = Color(0xFF003B73);

  // Sotetebb primary valtozat app barhoz, aktiv fejlcekhez.
  static const Color primaryDark = Color(0xFF002A52);

  // Akcio/gol szin: eros piros, fontos esemenyek hangsulyozasara.
  static const Color goalAction = Color(0xFFD7263D);

  // Vilagos semleges hatter teljes oldalakhoz.
  static const Color background = Color(0xFFFFFFFF);

  // Finom szurke hatter kartyak moge, szekciok elvalasztasahoz.
  static const Color backgroundMuted = Color(0xFFF3F5F7);

  // Kartya/surface szin emelt komponensekhez.
  static const Color surface = Color(0xFFE7ECF2);

  // Elsodleges szovegszin vilagos hatteren.
  static const Color textPrimary = Color(0xFF13243A);

  // Masodlagos szovegszin segedinformaciokhoz.
  static const Color textSecondary = Color(0xFF5F6B7A);

  // Vonalak, border es divider elemek szine.
  static const Color border = Color(0xFFD2D9E1);
}

class AppSpacing {
  const AppSpacing._();

  // Minimalis eltolas ikonok es szuk komponensek koze.
  static const double xs = 4.0;

  // Kis belso padding (pl. badge, cimke, chip).
  static const double sm = 8.0;

  // Alap spacing kisebb komponensekhez.
  static const double md = 12.0;

  // Standard spacing listakban, kartya paddinghoz.
  static const double lg = 16.0;

  // Nagyobb tavolsag kulonallo blokkok koze.
  static const double xl = 24.0;

  // Szekciok kozotti eros elvalasztas.
  static const double xxl = 32.0;
}

class AppRadius {
  const AppRadius._();

  // Enyhen kerekitett elemek (input, kis gomb).
  static const double sm = 6.0;

  // Altalanos kartya es gomb kerekitese.
  static const double md = 10.0;

  // Ertelmezett nagyobb radius kiemelt panelekhez.
  static const double lg = 14.0;

  // Pill jellegu elemekhez (chip, kapszula gomb).
  static const double pill = 999.0;
}
