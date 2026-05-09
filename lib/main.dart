import 'package:flutter/material.dart';
import 'package:minimal_notes/models/note_database.dart';
import 'package:minimal_notes/pages/notes_page.dart';
import 'package:minimal_notes/themes/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  // ✅ 1. Pastikan Flutter binding siap
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // ✅ 2. Inisialisasi database dengan error handling
    await NoteDatabase.initialize();
    print('✅ Database initialized successfully');
  } catch (e) {
    print('❌ Error initializing database: $e');
    // Tetap jalankan app meski database gagal init
  }

  runApp(
    MultiProvider(
      providers: [
        //note database provider
        ChangeNotifierProvider(create: (_) => NoteDatabase()),

        //theme provider
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ 3. Gunakan Consumer atau Selector untuk akses Provider
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const NotesPage(),
          theme: themeProvider.themeData, // ✅ Sekarang aman diakses
        );
      },
    );
  }
}
