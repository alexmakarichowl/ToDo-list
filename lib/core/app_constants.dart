import 'package:flutter/material.dart';

// --- ГЛОБАЛЬНИЙ СТАН ---
// ValueNotifier для перемикання теми (використовується в main та NotesPage)
final ValueNotifier<bool> isDarkNotifier = ValueNotifier(true);

// --- КОЛЬОРИ ---
const Color primaryDarkBackground = Color(0xFF1A1C3C); 
const Color cardDarkColor = Color(0xFF22254B);      
const Color accentTeal = Color(0xFF13E2A5);          
const Color lightScaffold = Color(0xFFEFEFFB);       
const Color redStrikeThrough = Color(0xFFEF5350); 