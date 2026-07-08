import 'dart:async';

import 'package:advanced_diary_app/auth.dart';
import 'package:advanced_diary_app/data/entry.dart';
import 'package:advanced_diary_app/data/user.dart';
import 'package:advanced_diary_app/screens/entry_detail_screen.dart';
import 'package:advanced_diary_app/screens/entry_form_screen.dart';
import 'package:advanced_diary_app/screens/login.dart';
import 'package:advanced_diary_app/utils/format_day.dart';
import 'package:advanced_diary_app/widgets/entry_list_tile.dart';
import 'package:advanced_diary_app/widgets/feeling_row.dart';
import 'package:advanced_diary_app/widgets/main_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:table_calendar/table_calendar.dart';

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
      title: 'advanced_diary_app',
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

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  AppUser? _user;

  List<Entry> _lastEntries = [];
  List<Entry> _entries = [];

  Map<DateTime, List<Entry>> _entriesByDay = {};

  bool _isLoadingLastEntries = false;
  bool _isLoadingEntries = false;
  String? _lastEntriesError;
  String? _entriesError;

  late TabController _tabController;

  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  DateTime _lastEntryDate = DateTime.now();

  @override
  void initState() {
    initGoogleOAuth();
    _tabController = TabController(length: 2, vsync: this);

    supabase.auth.onAuthStateChange.listen((data) {
      final sessionUser = data.session?.user;
      setState(() {
        _user = sessionUser != null
            ? AppUser.fromSupabaseUser(sessionUser)
            : null;
      });
      if (_user != null) {
        _fetchLastEntries();
        _fetchEntries();
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _fetchLastEntries() async {
    setState(() => _isLoadingLastEntries = true);
    try {
      final data = await supabase
          .from('entry')
          .select()
          .order('created_at', ascending: false)
          .limit(2);
      final entries = data.map((row) => Entry.fromJson(row)).toList();
      if (!mounted) return;
      setState(() {
        _lastEntries = entries;
        _lastEntriesError = null;
        _isLoadingLastEntries = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _lastEntriesError = e.toString();
        _isLoadingLastEntries = false;
      });
    }
  }

  Future<void> _fetchEntries() async {
    setState(() => _isLoadingEntries = true);
    try {
      final data = await supabase
          .from('entry')
          .select()
          .order('created_at', ascending: false);
      if (data.isNotEmpty) {
        _lastEntryDate = DateTime.parse(data.last['created_at']);
      }
      final entries = data.map((row) => Entry.fromJson(row)).toList();
      if (!mounted) return;
      setState(() {
        _entries = entries;
        _entriesByDay = _groupEntriesByDay(entries);
        _entriesError = null;
        _isLoadingEntries = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _entriesError = e.toString();
        _isLoadingEntries = false;
      });
    }
  }

  void _refetch() {
    _fetchLastEntries();
    _fetchEntries();
  }

  DateTime _dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  Map<DateTime, List<Entry>> _groupEntriesByDay(List<Entry> entries) {
    final map = <DateTime, List<Entry>>{};
    for (final entry in entries) {
      final day = _dateOnly(entry.createdAt);
      map.putIfAbsent(day, () => []).add(entry);
    }
    return map;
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
      builder: (context) {
        final colorScheme = Theme.of(context).colorScheme;
        return AlertDialog(
          title: const Text("Delete this entry?"),
          content: Text('"${entry.title}" will be permanently deleted.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(
                "Cancel",
                style: TextStyle(
                  color: colorScheme.onSurface.withValues(alpha: 0.75),
                ),
              ),
            ),
            TextButton(
              onPressed: () => {Navigator.pop(context, true)},
              child: const Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    try {
      await supabase.from('entry').delete().eq('id', entry.id);
      setState(() {
        _lastEntries = _lastEntries.where((e) => e.id != entry.id).toList();
        _entries = _entries.where((e) => e.id != entry.id).toList();
        _entriesByDay = _groupEntriesByDay(_entries);
      });
      _refetch();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to delete: $e')));
      }
    }
  }

  bool get _isProfileLoading =>
      (_isLoadingLastEntries && _lastEntries.isEmpty) ||
      (_isLoadingEntries && _entries.isEmpty);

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
        child: TabBarView(
          controller: _tabController,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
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
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: .w500,
                                  ),
                                  overflow: .ellipsis,
                                ),
                                Text(
                                  user.email,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.75),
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
                                              iconPath:
                                                  "assets/icons/logout.svg",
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
                  if (_isProfileLoading)
                    const SizedBox(
                      height: 240,
                      width: double.infinity,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else ...[
                    _buildLastEntriesSection(colorScheme),
                    _buildFeelingsSection(colorScheme),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: _buildAgendaTab(colorScheme),
            ),
          ],
        ),
      ),
      bottomNavigationBar: TabBar(
        controller: _tabController,
        tabs: [
          Tab(text: 'Profile', icon: Icon(Icons.person)),
          Tab(text: 'Agenda', icon: Icon(Icons.calendar_month)),
        ],
      ),
    );
  }

  Widget _buildLastEntriesSection(ColorScheme colorScheme) {
    if (_lastEntriesError != null) {
      return SizedBox(
        height: 120,
        width: double.infinity,
        child: Center(child: Text('Error: $_lastEntriesError')),
      );
    }
    if (_lastEntries.isEmpty) {
      return const SizedBox(
        height: 120,
        width: double.infinity,
        child: Center(child: Text('No entries yet.')),
      );
    }
    return Column(
      crossAxisAlignment: .start,
      children: [
        Padding(
          padding: const EdgeInsetsGeometry.only(bottom: 12, top: 4),
          child: Text(
            "Your last entries",
            style: TextStyle(fontSize: 22, fontWeight: .bold),
          ),
        ),
        Column(
          spacing: 12,
          children: _lastEntries.map((entry) {
            return EntryListTile(
              entry: entry,
              onTap: () => Navigator.push(
                context,
                SlideRightRoute(page: EntryDetailScreen(entry: entry)),
              ),
              onDelete: () => _confirmDelete(entry),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildFeelingsSection(ColorScheme colorScheme) {
    if (_entriesError != null) {
      return SizedBox(
        height: 120,
        width: double.infinity,
        child: Center(child: Text('Error: $_entriesError')),
      );
    }
    if (_entries.isEmpty) {
      return const SizedBox(
        height: 120,
        width: double.infinity,
        child: Center(child: Text('No entries yet.')),
      );
    }

    final entries = _entries;
    final happyPercentage =
        (entries.where((entry) => entry.feeling == Feeling.happy).length /
                entries.length *
                100)
            .round();
    final sadPercentage =
        (entries.where((entry) => entry.feeling == Feeling.sad).length /
                entries.length *
                100)
            .round();
    final neutralPercentage =
        (entries.where((entry) => entry.feeling == Feeling.neutral).length /
                entries.length *
                100)
            .round();

    return Column(
      crossAxisAlignment: .start,
      children: [
        Padding(
          padding: const EdgeInsetsGeometry.only(bottom: 12, top: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            spacing: 16,
            children: [
              Text(
                "Your feelings",
                style: TextStyle(fontSize: 22, fontWeight: .bold),
              ),
              Text(
                "${entries.length} ${entries.length == 1 ? 'entry' : 'entries'}",
                style: TextStyle(
                  fontSize: 16,
                  color: colorScheme.onSurface.withValues(alpha: 0.75),
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: .stretch,
          children: [
            FeelingRow(
              emoji: Feeling.happy.emoji,
              percentage: happyPercentage,
              barColor: colorScheme.primary,
            ),
            const SizedBox(height: 10),
            FeelingRow(
              emoji: Feeling.neutral.emoji,
              percentage: neutralPercentage,
              barColor: colorScheme.primary,
            ),
            const SizedBox(height: 10),
            FeelingRow(
              emoji: Feeling.sad.emoji,
              percentage: sadPercentage,
              barColor: colorScheme.primary,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAgendaTab(ColorScheme colorScheme) {
    final dayEntries =
        _entriesByDay[_dateOnly(_selectedDay)] ?? const <Entry>[];

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Text("Agenda", style: TextStyle(fontSize: 22, fontWeight: .bold)),
              TableCalendar(
                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
                firstDay: _lastEntryDate.subtract(Duration(days: 7)),
                lastDay: DateTime.now().add(Duration(days: 7)),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) {
                  return isSameDay(_selectedDay, day);
                },
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
                onPageChanged: (focusedDay) {
                  _focusedDay = focusedDay;
                },
                eventLoader: (day) => _entriesByDay[_dateOnly(day)] ?? const [],
                calendarBuilders: CalendarBuilders(
                  markerBuilder: (context, day, events) {
                    if (events.isEmpty) return null;
                    return Positioned(
                      bottom: 2,
                      child: Container(
                        width: 16,
                        height: 16,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${events.length}',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  textBaseline: TextBaseline.alphabetic,
                  spacing: 16,
                  children: [
                    Text(
                      formatDay(_selectedDay),
                      style: TextStyle(fontSize: 18, fontWeight: .bold),
                    ),
                    if (dayEntries.isNotEmpty)
                      Text(
                        '${dayEntries.length} ${dayEntries.length == 1 ? 'entry' : 'entries'}',
                        style: TextStyle(
                          fontSize: 14,
                          color: colorScheme.onSurface.withValues(alpha: 0.75),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (dayEntries.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 48),
                child: Text('No entries on this day.'),
              ),
            ),
          )
        else
          SliverList.separated(
            itemCount: dayEntries.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final entry = dayEntries[index];
              return EntryListTile(
                entry: entry,
                onTap: () => Navigator.push(
                  context,
                  SlideRightRoute(page: EntryDetailScreen(entry: entry)),
                ),
                onDelete: () => _confirmDelete(entry),
              );
            },
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
      ],
    );
  }
}
