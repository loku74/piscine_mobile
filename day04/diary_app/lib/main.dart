import 'dart:async';

import 'package:diary_app/auth.dart';
import 'package:diary_app/data/entry.dart';
import 'package:diary_app/data/user.dart';
import 'package:diary_app/screens/entry_detail_screen.dart';
import 'package:diary_app/screens/entry_form_screen.dart';
import 'package:diary_app/screens/login.dart';
import 'package:diary_app/widgets/entry_list_tile.dart';
import 'package:diary_app/widgets/main_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class SlideRightRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  SlideRightRoute({required this.page})
    : super(
        transitionDuration: const Duration(milliseconds: 142),
        reverseTransitionDuration: const Duration(milliseconds: 142),
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: animation.drive(
              Tween(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).chain(CurveTween(curve: Curves.easeOut)),
            ),
            child: child,
          );
        },
      );
}

Future<void> main() async {
  await dotenv.load();

  await Supabase.initialize(
    url: dotenv.get('SUPABASE_URL'),
    publishableKey: dotenv.get('SUPABASE_PUBLISHABLE_KEY'),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'diary_app',
      home: HomePage(),
      themeMode: ThemeMode.system,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          surface: Color(0xFFE5E5E5),
          surfaceBright: Color(0xFFF5F5F5),
          onSurface: Color(0xFF323232),
          primary: Colors.deepOrangeAccent,
        ),
        brightness: Brightness.light,
        splashColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        tabBarTheme: TabBarThemeData(
          overlayColor: WidgetStatePropertyAll(Colors.transparent),
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.dark(
          surface: Color(0xFF161616),
          surfaceBright: Color(0xFF323232),
          onSurface: Color(0xFFE5E5E5),
          primary: Colors.orangeAccent,
        ),
        brightness: Brightness.dark,
        splashColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        tabBarTheme: TabBarThemeData(
          overlayColor: WidgetStatePropertyAll(Colors.transparent),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  AppUser? _user;
  late Future<List<Entry>> _future;

  @override
  void initState() {
    super.initState();
    initGoogleOAuth();

    supabase.auth.onAuthStateChange.listen((data) {
      final sessionUser = data.session?.user;
      setState(() {
        _user = sessionUser != null
            ? AppUser.fromSupabaseUser(sessionUser)
            : null;
        if (_user != null) _future = _fetchEntries();
      });
    });
  }

  Future<List<Entry>> _fetchEntries() async {
    final data = await supabase
        .from('entry')
        .select()
        .order('created_at', ascending: false);
    return data.map((row) => Entry.fromJson(row)).toList();
  }

  void _refetch() {
    setState(() {
      _future = _fetchEntries();
    });
  }

  Future<void> _addEntry() async {
    final created = await Navigator.push<bool>(
      context,
      SlideRightRoute<bool>(page: const EntryFormScreen()),
    );

    if (created == true) _refetch();
  }

  Future<void> _confirmDelete(Entry entry) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete this entry?"),
        content: Text('"${entry.title}" will be permanently deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => {Navigator.pop(context, true)},
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await supabase.from('entry').delete().eq('id', entry.id);
      _refetch();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to delete: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (_user == null) {
      return LoginScreen();
    }
    final user = _user!;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _addEntry,
        backgroundColor: colorScheme.primary,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          child: Column(
            spacing: 42,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: colorScheme.surfaceBright,
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.all(12),
                  child: Row(
                    mainAxisSize: .max,
                    spacing: 16,
                    children: [
                      SizedBox(
                        height: 64,
                        width: 64,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.network(user.photoUrl),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.fullName,
                              style: TextStyle(fontSize: 20, fontWeight: .w500),
                              overflow: .ellipsis,
                            ),
                            Text(
                              user.email,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.75),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.settings),
                        onPressed: () {
                          Navigator.push(
                            context,
                            SlideRightRoute(
                              page: Scaffold(
                                appBar: AppBar(
                                  title: Text("Settings"),
                                  centerTitle: true,
                                ),
                                body: SafeArea(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      children: [
                                        MainActionButton(
                                          iconPath: "assets/icons/logout.svg",
                                          label: "Log out",
                                          style: .destructive,
                                          onPressed: () {
                                            signOut();
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: FutureBuilder<List<Entry>>(
                  future: _future,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == .waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }
                    final entries = snapshot.data!;
                    if (entries.isEmpty) {
                      return const Center(child: Text('No entries yet.'));
                    }
                    return Column(
                      crossAxisAlignment: .start,
                      children: [
                        Padding(
                          padding: const EdgeInsetsGeometry.only(
                            bottom: 12,
                            top: 4,
                          ),
                          child: Text(
                            "Your entries - ${entries.length}",
                            style: TextStyle(fontSize: 22, fontWeight: .bold),
                          ),
                        ),
                        Expanded(
                          child: ListView.separated(
                            itemCount: entries.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final entry = entries[index];
                              return EntryListTile(
                                entry: entry,
                                onTap: () => Navigator.push(
                                  context,
                                  SlideRightRoute(
                                    page: EntryDetailScreen(entry: entry),
                                  ),
                                ),
                                onDelete: () => _confirmDelete(entry),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
