import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';

typedef JsonMap = Map<String, dynamic>;

class AppBrandConfig {
  static const String appName = 'ELITECUP';
  static const String logoAsset = 'assets/elitecup_icons.jpeg';
  static const String stadiumAsset = 'assets/ucl_stadium.jpg';
}

class NightSkyPalette {
  static const Color abyssNavy = Color(0xFF040914);
  static const Color deepNightBlue = Color(0xFF081226);
  static const Color airForceNavy = Color(0xFF0D1E3A);
  static const Color cardNight = Color(0xFF0B182E);
  static const Color cardNightElevated = Color(0xFF102342);
  static const Color skyAccent = Color(0xFF38BDF8);
  static const Color airForceBlue = Color(0xFF1D63B8);
  static const Color borderBlue = Color(0xFF1E3A5F);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const TournamentApp());
}

class TournamentApp extends StatefulWidget {
  const TournamentApp({super.key});

  @override
  State<TournamentApp> createState() => _TournamentAppState();
}

class _TournamentAppState extends State<TournamentApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lightScheme = ColorScheme.fromSeed(
      seedColor: NightSkyPalette.airForceBlue,
      primary: NightSkyPalette.airForceBlue,
      brightness: Brightness.light,
    );

    final darkScheme = ColorScheme.fromSeed(
      seedColor: NightSkyPalette.skyAccent,
      primary: NightSkyPalette.skyAccent,
      onPrimary: NightSkyPalette.abyssNavy,
      secondary: const Color(0xFF60A5FA),
      surface: NightSkyPalette.deepNightBlue,
      surfaceContainerLow: NightSkyPalette.cardNight,
      surfaceContainerHigh: NightSkyPalette.cardNightElevated,
      surfaceContainerHighest: NightSkyPalette.airForceNavy,
      outlineVariant: NightSkyPalette.borderBlue,
      brightness: Brightness.dark,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppBrandConfig.appName,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: lightScheme,
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFFEFF6FF).withValues(alpha: 0.88),
          surfaceTintColor: Colors.transparent,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFFEFF6FF).withValues(alpha: 0.94),
          indicatorColor: NightSkyPalette.airForceBlue.withValues(alpha: 0.16),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: darkScheme,
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: AppBarTheme(
          backgroundColor: NightSkyPalette.abyssNavy.withValues(alpha: 0.82),
          surfaceTintColor: Colors.transparent,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: NightSkyPalette.abyssNavy.withValues(alpha: 0.92),
          indicatorColor: NightSkyPalette.skyAccent.withValues(alpha: 0.2),
        ),
      ),
      builder: (context, child) {
        return _NightSkyBackground(
          isDark: _themeMode == ThemeMode.dark,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: _SplashScreen(
        onFinished: (ctx) {
          Navigator.of(ctx).pushReplacement(
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 450),
              pageBuilder: (_, _, _) => LeagueDashboardScreen(
                isDark: _themeMode == ThemeMode.dark,
                onToggleTheme: _toggleTheme,
              ),
              transitionsBuilder: (_, animation, _, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            ),
          );
        },
      ),
    );
  }
}

class _NightSkyBackground extends StatelessWidget {
  final bool isDark;
  final Widget child;

  const _NightSkyBackground({
    required this.isDark,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? const [
                      NightSkyPalette.abyssNavy,
                      NightSkyPalette.deepNightBlue,
                      NightSkyPalette.airForceNavy,
                      NightSkyPalette.abyssNavy,
                    ]
                  : const [
                      Color(0xFFDBEAFE),
                      Color(0xFFEFF6FF),
                      Color(0xFFF8FAFC),
                    ],
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: Opacity(
              opacity: isDark ? 0.16 : 0.12,
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  isDark ? NightSkyPalette.airForceNavy : Colors.white,
                  BlendMode.modulate,
                ),
                child: Image.asset(
                  AppBrandConfig.stadiumAsset,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: -120,
          right: -90,
          child: IgnorePointer(
            child: Container(
              width: 340,
              height: 340,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    (isDark
                            ? NightSkyPalette.skyAccent
                            : NightSkyPalette.airForceBlue)
                        .withValues(alpha: isDark ? 0.14 : 0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -140,
          left: -100,
          child: IgnorePointer(
            child: Container(
              width: 380,
              height: 380,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    NightSkyPalette.airForceBlue
                        .withValues(alpha: isDark ? 0.22 : 0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _SplashScreen extends StatefulWidget {
  final void Function(BuildContext context) onFinished;

  const _SplashScreen({required this.onFinished});

  @override
  State<_SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<_SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scaleAnim = Tween<double>(begin: 0.84, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();

    _timer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        widget.onFinished(context);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SizedBox(
        width: double.infinity,
        child: FadeTransition(
          opacity: _fadeAnim,
          child: ScaleTransition(
            scale: _scaleAnim,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _BrandLogoWidget(size: 126, primaryColor: colors.primary),
                const SizedBox(height: 22),
                Text(
                  AppBrandConfig.appName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'MATCHES • TABLE • KNOCKOUT • STATS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.6,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandLogoWidget extends StatelessWidget {
  final double size;
  final Color primaryColor;

  const _BrandLogoWidget({
    required this.size,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.22),
        border: Border.all(
          color: primaryColor.withValues(alpha: 0.65),
          width: 2.0,
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.28),
            blurRadius: 18,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.22),
        child: Image.asset(
          AppBrandConfig.logoAsset,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _defaultEmblem(),
        ),
      ),
    );
  }

  Widget _defaultEmblem() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: primaryColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(size * 0.22),
      ),
      child: Icon(
        Icons.emoji_events_rounded,
        size: size * 0.52,
        color: primaryColor,
      ),
    );
  }
}

class TeamModel {
  final String id;
  String name;
  String country;
  int pot;
  String logoUrl;
  Color color;

  TeamModel({
    required this.id,
    required this.name,
    this.country = '',
    this.pot = 1,
    this.logoUrl = '',
    this.color = const Color(0xFF38BDF8),
  });

  factory TeamModel.fromDoc(DocumentSnapshot doc) {
    final raw = doc.data();
    final data = raw is Map ? raw : const {};
    final rawPot = (data['pot'] as int?) ?? 1;
    return TeamModel(
      id: doc.id,
      name: (data['name'] as String?) ?? 'Unknown',
      country: (data['country'] as String?) ?? '',
      pot: rawPot.clamp(1, 4),
      logoUrl: (data['logoUrl'] as String?) ?? '',
      color: Color((data['color'] as int?) ?? 0xFF38BDF8),
    );
  }
}

enum MatchStatus { scheduled, live, finished }

class MatchModel {
  final String id;
  final String homeTeamId;
  final String awayTeamId;
  int homeScore;
  int awayScore;
  int homeAssists;
  int awayAssists;
  int homeChances;
  int awayChances;
  int homePenalties;
  int awayPenalties;
  int homeYellow;
  int awayYellow;
  int homeRed;
  int awayRed;
  int matchday;
  MatchStatus status;
  DateTime scheduledAt;

  MatchModel({
    required this.id,
    required this.homeTeamId,
    required this.awayTeamId,
    this.homeScore = 0,
    this.awayScore = 0,
    this.homeAssists = 0,
    this.awayAssists = 0,
    this.homeChances = 0,
    this.awayChances = 0,
    this.homePenalties = 0,
    this.awayPenalties = 0,
    this.homeYellow = 0,
    this.awayYellow = 0,
    this.homeRed = 0,
    this.awayRed = 0,
    this.matchday = 1,
    this.status = MatchStatus.scheduled,
    required this.scheduledAt,
  });

  factory MatchModel.fromDoc(DocumentSnapshot doc) {
    final raw = doc.data();
    final data = raw is Map ? raw : const {};
    final statusStr = (data['status'] as String?) ?? 'scheduled';
    final parsedStatus = MatchStatus.values.firstWhere(
      (e) => e.name == statusStr,
      orElse: () => MatchStatus.scheduled,
    );

    DateTime parsedTime = DateTime.now();
    final rawScheduled = data['scheduledAt'];
    final rawCreated = data['createdAt'];
    if (rawScheduled is Timestamp) {
      parsedTime = rawScheduled.toDate();
    } else if (rawCreated is Timestamp) {
      parsedTime = rawCreated.toDate();
    }

    return MatchModel(
      id: doc.id,
      homeTeamId: (data['homeTeamId'] as String?) ?? '',
      awayTeamId: (data['awayTeamId'] as String?) ?? '',
      homeScore: (data['homeScore'] as int?) ?? 0,
      awayScore: (data['awayScore'] as int?) ?? 0,
      homeAssists: (data['homeAssists'] as int?) ?? 0,
      awayAssists: (data['awayAssists'] as int?) ?? 0,
      homeChances: (data['homeChances'] as int?) ?? 0,
      awayChances: (data['awayChances'] as int?) ?? 0,
      homePenalties: (data['homePenalties'] as int?) ?? 0,
      awayPenalties: (data['awayPenalties'] as int?) ?? 0,
      homeYellow: (data['homeYellow'] as int?) ?? 0,
      awayYellow: (data['awayYellow'] as int?) ?? 0,
      homeRed: (data['homeRed'] as int?) ?? 0,
      awayRed: (data['awayRed'] as int?) ?? 0,
      matchday: (data['matchday'] as int?) ?? 1,
      status: parsedStatus,
      scheduledAt: parsedTime,
    );
  }
}

class TeamStanding {
  final TeamModel team;
  int played = 0;
  int won = 0;
  int drawn = 0;
  int lost = 0;
  int goalsFor = 0;
  int goalsAgainst = 0;
  int assists = 0;
  int chancesCreated = 0;
  int penalties = 0;
  int yellowCards = 0;
  int redCards = 0;

  TeamStanding(this.team);

  int get goalDifference => goalsFor - goalsAgainst;
  int get points => (won * 3) + drawn;
  int get cardPoints => yellowCards + (redCards * 3);
  double get goalsPerGame => played == 0 ? 0 : goalsFor / played;
  double get concededPerGame => played == 0 ? 0 : goalsAgainst / played;
}

class KnockoutTieData {
  final String id;
  final String stage;
  final String label;
  final String seedBadge;
  final TeamModel? teamA;
  final TeamModel? teamB;
  final String placeholderA;
  final String placeholderB;
  final int leg1A;
  final int leg1B;
  final int leg2A;
  final int leg2B;
  final String status;
  final String penWinner;
  final DateTime leg1At;
  final DateTime leg2At;
  final bool isSingleLeg;

  const KnockoutTieData({
    required this.id,
    required this.stage,
    required this.label,
    this.seedBadge = '',
    required this.teamA,
    required this.teamB,
    required this.placeholderA,
    required this.placeholderB,
    this.leg1A = 0,
    this.leg1B = 0,
    this.leg2A = 0,
    this.leg2B = 0,
    this.status = 'scheduled',
    this.penWinner = '',
    required this.leg1At,
    required this.leg2At,
    this.isSingleLeg = false,
  });

  int get aggA => isSingleLeg ? leg1A : (leg1A + leg2A);
  int get aggB => isSingleLeg ? leg1B : (leg1B + leg2B);

  TeamModel? get winner {
    if (status != 'finished' || teamA == null || teamB == null) return null;
    if (aggA > aggB) return teamA;
    if (aggB > aggA) return teamB;
    if (penWinner == 'A') return teamA;
    if (penWinner == 'B') return teamB;
    return null;
  }
}

class KnockoutState {
  final bool drawn;
  final List<KnockoutTieData> playoffs;
  final List<KnockoutTieData> roundOf16;
  final List<KnockoutTieData> quarterFinals;
  final List<KnockoutTieData> semiFinals;
  final KnockoutTieData finalTie;

  const KnockoutState({
    required this.drawn,
    required this.playoffs,
    required this.roundOf16,
    required this.quarterFinals,
    required this.semiFinals,
    required this.finalTie,
  });

  List<KnockoutTieData> get allTies => [
        ...playoffs,
        ...roundOf16,
        ...quarterFinals,
        ...semiFinals,
        finalTie,
      ];
}

class _KnockoutLegItem {
  final KnockoutTieData tie;
  final int legNumber;
  final DateTime scheduledAt;

  const _KnockoutLegItem({
    required this.tie,
    required this.legNumber,
    required this.scheduledAt,
  });
}

class _DrawnFixturePair {
  final String homeId;
  final String awayId;

  const _DrawnFixturePair(this.homeId, this.awayId);
}

String _formatFullDate(DateTime dt) {
  const weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${weekdays[dt.weekday - 1]}, ${dt.day} ${months[dt.month - 1]} ${dt.year}';
}

String _formatShortDateTime(DateTime dt) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final hh = dt.hour.toString().padLeft(2, '0');
  final mm = dt.minute.toString().padLeft(2, '0');
  return '${dt.day} ${months[dt.month - 1]} • $hh:$mm';
}

String _formatClock(DateTime dt) {
  final hh = dt.hour.toString().padLeft(2, '0');
  final mm = dt.minute.toString().padLeft(2, '0');
  return '$hh:$mm';
}

Color _potColor(int pot) {
  switch (pot) {
    case 1:
      return const Color(0xFF38BDF8);
    case 2:
      return const Color(0xFF34D399);
    case 3:
      return const Color(0xFFFBBF24);
    default:
      return const Color(0xFFA78BFA);
  }
}

// ---------------------------------------------------------------------------
// Result and qualification sentences (worked out from the scores)
// ---------------------------------------------------------------------------

const int _leagueMatchesPerTeam = 8;

String _leagueResultSentence(MatchModel match, String home, String away) {
  if (match.homeScore > match.awayScore) {
    return '$home won against $away';
  }
  if (match.awayScore > match.homeScore) {
    return '$away won against $home';
  }
  return "It's a tie between $home and $away";
}

/// Returns, for each match id, the qualification sentences to show on it.
/// A team's sentence appears on its most recent finished match.
Map<String, List<String>> _leagueQualificationNotes(
  List<MatchModel> matches,
  List<TeamStanding> standings,
) {
  final points = <String, int>{for (final s in standings) s.team.id: 0};
  final total = <String, int>{for (final s in standings) s.team.id: 0};
  final remaining = <String, int>{for (final s in standings) s.team.id: 0};
  final lastFinished = <String, MatchModel>{};

  for (final m in matches) {
    final home = m.homeTeamId;
    final away = m.awayTeamId;
    if (!points.containsKey(home) || !points.containsKey(away)) continue;

    total[home] = total[home]! + 1;
    total[away] = total[away]! + 1;

    if (m.status != MatchStatus.finished) {
      remaining[home] = remaining[home]! + 1;
      remaining[away] = remaining[away]! + 1;
      continue;
    }

    if (m.homeScore > m.awayScore) {
      points[home] = points[home]! + 3;
    } else if (m.awayScore > m.homeScore) {
      points[away] = points[away]! + 3;
    } else {
      points[home] = points[home]! + 1;
      points[away] = points[away]! + 1;
    }

    for (final id in [home, away]) {
      final previous = lastFinished[id];
      final isLater = previous == null ||
          m.matchday > previous.matchday ||
          (m.matchday == previous.matchday &&
              m.scheduledAt.isAfter(previous.scheduledAt));
      if (isLater) lastFinished[id] = m;
    }
  }

  // Say nothing until the whole league schedule exists.
  if (standings.isEmpty ||
      total.values.any((count) => count < _leagueMatchesPerTeam)) {
    return {};
  }

  final leagueOver = remaining.values.every((count) => count == 0);
  final notes = <String, List<String>>{};

  for (var i = 0; i < standings.length; i++) {
    final team = standings[i].team;
    final match = lastFinished[team.id];
    if (match == null) continue;

    String? sentence;
    if (leagueOver) {
      final rank = i + 1;
      if (rank <= 8) {
        sentence = '${team.name} qualified to the Round of 16';
      } else if (rank <= 24) {
        sentence = '${team.name} qualified to the Play-offs';
      } else {
        sentence = '${team.name} has been eliminated';
      }
    } else {
      // How many other teams could still reach this team's points?
      final rivals = standings.where((other) {
        final id = other.team.id;
        return id != team.id &&
            points[id]! + remaining[id]! * 3 >= points[team.id]!;
      }).length;

      if (standings.length > 8 && rivals < 8) {
        sentence = '${team.name} has qualified to the Round of 16';
      } else if (standings.length > 24 && rivals < 24) {
        sentence = '${team.name} has qualified to the knockout stage';
      }
    }

    if (sentence != null) {
      notes.putIfAbsent(match.id, () => []).add(sentence);
    }
  }

  return notes;
}

String _nextRoundName(String stage) {
  switch (stage) {
    case 'Play-offs':
      return 'the Round of 16';
    case 'Round of 16':
      return 'the Quarter-finals';
    case 'Quarter-final':
      return 'the Semi-finals';
    default:
      return 'the Final';
  }
}

/// Sentence saying who went through, once a knockout tie is finished.
String? _qualificationSentence(KnockoutTieData tie) {
  if (tie.status != 'finished' ||
      tie.teamA == null ||
      tie.teamB == null) {
    return null;
  }
  final winner = tie.winner;
  if (winner == null) {
    return 'Tied: waiting for the penalty winner';
  }
  final onPenalties = tie.aggA == tie.aggB ? ' on penalties' : '';
  if (tie.stage == 'Final') {
    return '${winner.name} won ELITECUP$onPenalties!';
  }
  return '${winner.name} qualified to ${_nextRoundName(tie.stage)}$onPenalties';
}

/// Sentences for one leg of a finished knockout tie.
List<String> _knockoutLegSentences(KnockoutTieData tie, int legNumber) {
  final teamA = tie.teamA;
  final teamB = tie.teamB;
  if (tie.status != 'finished' || teamA == null || teamB == null) {
    return const [];
  }

  final goalsA = legNumber == 1 ? tie.leg1A : tie.leg2A;
  final goalsB = legNumber == 1 ? tie.leg1B : tie.leg2B;
  final subject = tie.isSingleLeg ? 'the final' : 'leg $legNumber';

  final String result;
  if (goalsA > goalsB) {
    result = '${teamA.name} won $subject';
  } else if (goalsB > goalsA) {
    result = '${teamB.name} won $subject';
  } else {
    result = '${subject[0].toUpperCase()}${subject.substring(1)} was a tie';
  }

  final qualification = _qualificationSentence(tie);
  final isDecidingLeg = tie.isSingleLeg || legNumber == 2;
  return [
    result,
    if (isDecidingLeg && qualification != null) qualification,
  ];
}

/// The highlighted sentence box inside a match card.
class _MatchSentences extends StatelessWidget {
  final List<String> sentences;

  const _MatchSentences({required this.sentences});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          for (final sentence in sentences)
            Text(
              sentence,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: colors.primary,
              ),
            ),
        ],
      ),
    );
  }
}

class _AdminLoginDialog extends StatefulWidget {
  const _AdminLoginDialog();

  @override
  State<_AdminLoginDialog> createState() => _AdminLoginDialogState();
}

class _AdminLoginDialogState extends State<_AdminLoginDialog> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _email.text.trim(),
        password: _password.text,
      );
      if (mounted) Navigator.pop(context);
    } on FirebaseAuthException catch (error) {
      debugPrint('Sign-in failed: ${error.code}');
      if (mounted) {
        setState(() {
          _loading = false;
          _error = 'Sign-in failed. Check your email and password.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Admin Login'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          TextField(
            controller: _password,
            obscureText: true,
            onSubmitted: (_) => _signIn(),
            decoration: const InputDecoration(labelText: 'Password'),
          ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(_error!, style: const TextStyle(color: Colors.redAccent)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _loading ? null : _signIn,
          child: Text(_loading ? 'Signing in...' : 'Sign in'),
        ),
      ],
    );
  }
}

/// Lower case without accents, so "atletico" finds "Atlético".
String _searchKey(String text) {
  const accents = 'àáâãäåçèéêëìíîïñòóôõöøùúûüýÿšžćčđ';
  const plain = 'aaaaaaceeeeiiiinoooooouuuuyyszccd';
  var result = text.toLowerCase();
  for (var i = 0; i < accents.length; i++) {
    result = result.replaceAll(accents[i], plain[i]);
  }
  return result.trim();
}

class _TeamSearchDialog extends StatefulWidget {
  final List<TeamModel> teams;

  const _TeamSearchDialog({required this.teams});

  @override
  State<_TeamSearchDialog> createState() => _TeamSearchDialogState();
}

class _TeamSearchDialogState extends State<_TeamSearchDialog> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = _searchKey(_query);
    final results = widget.teams
        .where((team) =>
            _searchKey(team.name).contains(query) ||
            _searchKey(team.country).contains(query))
        .toList();

    return AlertDialog(
      title: const Text('Search Team'),
      content: SizedBox(
        width: 420,
        height: 420,
        child: Column(
          children: [
            TextField(
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Team or country name',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (value) => setState(() => _query = value),
              onSubmitted: (_) {
                if (results.isNotEmpty) {
                  Navigator.pop(context, results.first);
                }
              },
            ),
            const SizedBox(height: 8),
            Expanded(
              child: results.isEmpty
                  ? const Center(child: Text('No team found.'))
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (_, index) {
                        final team = results[index];
                        return ListTile(
                          leading: _TeamLogo(team: team, size: 32),
                          title: Text(team.name),
                          subtitle: team.country.isEmpty
                              ? null
                              : Text(team.country),
                          onTap: () => Navigator.pop(context, team),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}

class LeagueDashboardScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const LeagueDashboardScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<LeagueDashboardScreen> createState() => _LeagueDashboardScreenState();
}

class _LeagueDashboardScreenState extends State<LeagueDashboardScreen> {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  // Admin buttons appear after signing in. The Firestore rules are what
  // actually stop everyone else from changing data.
  bool _isAdmin = FirebaseAuth.instance.currentUser != null;
  StreamSubscription<User?>? _authSubscription;

  @override
  void initState() {
    super.initState();
    _authSubscription =
        FirebaseAuth.instance.authStateChanges().listen((user) {
      if (mounted) setState(() => _isAdmin = user != null);
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  void _openAdminLogin() {
    showDialog(
      context: context,
      builder: (_) => const _AdminLoginDialog(),
    );
  }

  int _selectedTab = 0;

  static const List<Color> _presetColors = [
    Color(0xFF38BDF8),
    Color(0xFF1D63B8),
    Color(0xFFEF0107),
    Color(0xFFFEBE10),
    Color(0xFFA50044),
    Color(0xFF6A1B9A),
    Color(0xFF00A86B),
    Color(0xFFFF6F00),
  ];

  static const List<String> _commonCountries = [
    'Spain',
    'England',
    'Germany',
    'Italy',
    'France',
    'Portugal',
    'Netherlands',
    'Argentina',
    'Brazil',
    'Morocco',
  ];

  TeamModel? _teamById(List<TeamModel> teams, String id) {
    if (id.isEmpty) return null;
    for (final t in teams) {
      if (t.id == id) return t;
    }
    return null;
  }

  List<TeamStanding> _computeStandings(
    List<TeamModel> teams,
    List<MatchModel> matches,
  ) {
    final Map<String, TeamStanding> table = {
      for (final team in teams) team.id: TeamStanding(team),
    };

    for (final match in matches) {
      if (match.status == MatchStatus.scheduled) continue;

      final home = table[match.homeTeamId];
      final away = table[match.awayTeamId];
      if (home == null || away == null) continue;

      home.played++;
      away.played++;
      home.goalsFor += match.homeScore;
      home.goalsAgainst += match.awayScore;
      away.goalsFor += match.awayScore;
      away.goalsAgainst += match.homeScore;
      home.assists += match.homeAssists;
      away.assists += match.awayAssists;
      home.chancesCreated += match.homeChances;
      away.chancesCreated += match.awayChances;
      home.penalties += match.homePenalties;
      away.penalties += match.awayPenalties;
      home.yellowCards += match.homeYellow;
      away.yellowCards += match.awayYellow;
      home.redCards += match.homeRed;
      away.redCards += match.awayRed;

      if (match.homeScore > match.awayScore) {
        home.won++;
        away.lost++;
      } else if (match.homeScore < match.awayScore) {
        away.won++;
        home.lost++;
      } else {
        home.drawn++;
        away.drawn++;
      }
    }

    final list = table.values.toList();
    list.sort((a, b) {
      final ptsCmp = b.points.compareTo(a.points);
      if (ptsCmp != 0) return ptsCmp;
      final gdCmp = b.goalDifference.compareTo(a.goalDifference);
      if (gdCmp != 0) return gdCmp;
      final gfCmp = b.goalsFor.compareTo(a.goalsFor);
      if (gfCmp != 0) return gfCmp;
      final cardsCmp = a.cardPoints.compareTo(b.cardPoints);
      if (cardsCmp != 0) return cardsCmp;
      return a.team.name.compareTo(b.team.name);
    });

    return list;
  }

  void _openTeamDetailsSheet({
    required TeamModel team,
    required List<TeamModel> allTeams,
    required List<MatchModel> allMatches,
    required List<TeamStanding> standings,
  }) {
    final rankIndex = standings.indexWhere((s) => s.team.id == team.id);
    final standing = rankIndex >= 0 ? standings[rankIndex] : null;
    final rankText = rankIndex >= 0 ? '#${rankIndex + 1}' : '-';

    final teamMatches = allMatches
        .where((m) => m.homeTeamId == team.id || m.awayTeamId == team.id)
        .toList()
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

    final playedMatches = teamMatches
        .where((m) => m.status != MatchStatus.scheduled)
        .toList()
        .reversed
        .toList();
    final upcomingMatches = teamMatches
        .where((m) => m.status == MatchStatus.scheduled)
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final colors = Theme.of(ctx).colorScheme;
        final pColor = _potColor(team.pot);

        return DraggableScrollableSheet(
          initialChildSize: 0.78,
          minChildSize: 0.45,
          maxChildSize: 0.94,
          builder: (_, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
                children: [
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: colors.onSurfaceVariant.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      _TeamLogo(team: team, size: 54),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              team.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                if (team.country.isNotEmpty)
                                  _InfoPill(
                                    icon: Icons.public,
                                    label: team.country,
                                    color: colors.onSurfaceVariant,
                                  ),
                                _InfoPill(
                                  icon: Icons.layers_outlined,
                                  label: 'Pot ${team.pot}',
                                  color: pColor,
                                ),
                                _InfoPill(
                                  icon: Icons.leaderboard,
                                  label: 'Rank $rankText',
                                  color: colors.primary,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (_isAdmin)
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () {
                            Navigator.pop(ctx);
                            _openTeamFormDialog(
                              existingTeam: team,
                              allTeams: allTeams,
                            );
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _StatBox(
                          label: 'PTS',
                          value: '${standing?.points ?? 0}',
                          highlight: true,
                        ),
                        _StatBox(
                          label: 'MP',
                          value: '${standing?.played ?? 0}',
                        ),
                        _StatBox(
                          label: 'W-D-L',
                          value:
                              '${standing?.won ?? 0}-${standing?.drawn ?? 0}-${standing?.lost ?? 0}',
                        ),
                        _StatBox(
                          label: 'GD',
                          value: standing == null
                              ? '0'
                              : (standing.goalDifference > 0
                                  ? '+${standing.goalDifference}'
                                  : '${standing.goalDifference}'),
                        ),
                        _StatBox(
                          label: 'GF:GA',
                          value:
                              '${standing?.goalsFor ?? 0}:${standing?.goalsAgainst ?? 0}',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerHigh.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _StatBox(
                          label: 'ASSISTS',
                          value: '${standing?.assists ?? 0}',
                        ),
                        _StatBox(
                          label: 'CHANCES',
                          value: '${standing?.chancesCreated ?? 0}',
                        ),
                        _StatBox(
                          label: 'PENS',
                          value: '${standing?.penalties ?? 0}',
                        ),
                        _StatBox(
                          label: 'YELLOWS',
                          value: '${standing?.yellowCards ?? 0}',
                        ),
                        _StatBox(
                          label: 'REDS',
                          value: '${standing?.redCards ?? 0}',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Icon(
                        Icons.history_rounded,
                        size: 18,
                        color: colors.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Played Matches (${playedMatches.length})',
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (playedMatches.isEmpty)
                    _EmptyHistoryBox(
                      text: 'No played matches recorded for ${team.name} yet.',
                    )
                  else
                    ...playedMatches.map(
                      (m) => _TeamFixtureTile(
                        match: m,
                        focusTeamId: team.id,
                        teamLookup: (id) => _teamById(allTeams, id),
                        isPlayed: true,
                      ),
                    ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(
                        Icons.event_available_rounded,
                        size: 18,
                        color: colors.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Coming Matches (${upcomingMatches.length})',
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (upcomingMatches.isEmpty)
                    _EmptyHistoryBox(
                      text: 'No upcoming matches scheduled for ${team.name}.',
                    )
                  else
                    ...upcomingMatches.map(
                      (m) => _TeamFixtureTile(
                        match: m,
                        focusTeamId: team.id,
                        teamLookup: (id) => _teamById(allTeams, id),
                        isPlayed: false,
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  bool _sameCountry(TeamModel a, TeamModel b) {
    final ca = a.country.trim().toLowerCase();
    final cb = b.country.trim().toLowerCase();
    if (ca.isEmpty || cb.isEmpty) return false;
    return ca == cb;
  }

  List<TeamModel>? _findIntraPotCycle(
    List<TeamModel> potTeams,
    Random rng, {
    required bool enforceCountryProtection,
  }) {
    final k = potTeams.length;
    final pool = [...potTeams]..shuffle(rng);
    final path = <TeamModel>[pool[0]];
    final used = List<bool>.filled(k, false);
    used[0] = true;

    bool backtrack(int depth) {
      if (depth == k) {
        if (enforceCountryProtection && _sameCountry(path.last, path.first)) {
          return false;
        }
        return true;
      }
      final indices = List<int>.generate(k, (i) => i)..shuffle(rng);
      for (final idx in indices) {
        if (used[idx]) continue;
        final candidate = pool[idx];
        if (enforceCountryProtection && _sameCountry(path.last, candidate)) {
          continue;
        }
        used[idx] = true;
        path.add(candidate);
        if (backtrack(depth + 1)) return true;
        path.removeLast();
        used[idx] = false;
      }
      return false;
    }

    return backtrack(1) ? path : null;
  }

  List<TeamModel>? _findBipartiteMatching(
    List<TeamModel> potA,
    List<TeamModel> potB,
    Random rng, {
    List<TeamModel>? forbiddenPairWithA,
    required bool enforceCountryProtection,
    required bool avoidDuplicateForeignCountry,
  }) {
    final k = potA.length;
    final orderA = List<int>.generate(k, (i) => i)..shuffle(rng);
    final assignedB = List<TeamModel?>.filled(k, null);
    final usedB = List<bool>.filled(k, false);

    bool backtrack(int step) {
      if (step == k) return true;
      final aIdx = orderA[step];
      final teamA = potA[aIdx];
      final bIndices = List<int>.generate(k, (i) => i)..shuffle(rng);

      for (final bIdx in bIndices) {
        if (usedB[bIdx]) continue;
        final teamB = potB[bIdx];
        if (forbiddenPairWithA != null &&
            forbiddenPairWithA[aIdx].id == teamB.id) {
          continue;
        }
        if (enforceCountryProtection && _sameCountry(teamA, teamB)) {
          continue;
        }
        if (avoidDuplicateForeignCountry &&
            forbiddenPairWithA != null &&
            _sameCountry(forbiddenPairWithA[aIdx], teamB)) {
          continue;
        }

        usedB[bIdx] = true;
        assignedB[aIdx] = teamB;
        if (backtrack(step + 1)) return true;
        assignedB[aIdx] = null;
        usedB[bIdx] = false;
      }
      return false;
    }

    if (!backtrack(0)) return null;
    return assignedB.cast<TeamModel>();
  }

  List<List<_DrawnFixturePair>>? _partitionIntoEightMatchdays(
    List<_DrawnFixturePair> allEdges,
    int teamCount,
    Random rng,
  ) {
    for (int attempt = 0; attempt < 60; attempt++) {
      final remaining = [...allEdges]..shuffle(rng);
      final matchdays = <List<_DrawnFixturePair>>[];
      final lastWasHome = <String, bool>{};
      bool failed = false;

      for (int md = 0; md < 8; md++) {
        final targetPairs = teamCount ~/ 2;
        remaining.sort((a, b) {
          int score(_DrawnFixturePair e) {
            int s = rng.nextInt(3);
            if (lastWasHome[e.homeId] == false) s += 3;
            if (lastWasHome[e.awayId] == true) s += 3;
            return s;
          }

          return score(b).compareTo(score(a));
        });

        final usedTeams = <String>{};
        final chosenIndices = <int>[];

        bool pickMatching(int startIdx) {
          if (chosenIndices.length == targetPairs) return true;
          if (remaining.length - startIdx <
              targetPairs - chosenIndices.length) {
            return false;
          }
          for (int i = startIdx; i < remaining.length; i++) {
            final edge = remaining[i];
            if (usedTeams.contains(edge.homeId) ||
                usedTeams.contains(edge.awayId)) {
              continue;
            }
            usedTeams.add(edge.homeId);
            usedTeams.add(edge.awayId);
            chosenIndices.add(i);
            if (pickMatching(i + 1)) return true;
            chosenIndices.removeLast();
            usedTeams.remove(edge.homeId);
            usedTeams.remove(edge.awayId);
          }
          return false;
        }

        if (!pickMatching(0)) {
          failed = true;
          break;
        }

        final mdList = <_DrawnFixturePair>[];
        chosenIndices.sort((a, b) => b.compareTo(a));
        for (final idx in chosenIndices) {
          final edge = remaining.removeAt(idx);
          mdList.add(edge);
          lastWasHome[edge.homeId] = true;
          lastWasHome[edge.awayId] = false;
        }
        matchdays.add(mdList);
      }

      if (!failed && matchdays.length == 8) {
        return matchdays;
      }
    }
    return null;
  }

  Future<void> _autoBalancePots(List<TeamModel> teams) async {
    if (teams.isEmpty) return;
    final batch = _db.batch();
    for (int i = 0; i < teams.length; i++) {
      final assignedPot = (i % 4) + 1;
      batch.update(_db.collection('teams').doc(teams[i].id), {
        'pot': assignedPot,
      });
    }
    await batch.commit();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Distributed all clubs across Pots 1, 2, 3, and 4.'),
        ),
      );
    }
  }

  Future<void> _generateUclFourPotSchedule(
    List<TeamModel> teams, {
    required bool hasExistingMatches,
  }) async {
    final pots = <int, List<TeamModel>>{
      1: teams.where((t) => t.pot == 1).toList(),
      2: teams.where((t) => t.pot == 2).toList(),
      3: teams.where((t) => t.pot == 3).toList(),
      4: teams.where((t) => t.pot == 4).toList(),
    };

    final k = pots[1]!.length;
    final equalPots =
        pots[2]!.length == k && pots[3]!.length == k && pots[4]!.length == k;

    if (!equalPots || k < 3) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 5),
            content: Text(
              'Each of the 4 pots must have the same number of clubs (minimum 3 per pot). Currently: P1(${pots[1]!.length}), P2(${pots[2]!.length}), P3(${pots[3]!.length}), P4(${pots[4]!.length}).',
            ),
          ),
        );
      }
      return;
    }

    if (hasExistingMatches && mounted) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Run 4-Pot UCL League Draw?'),
          content: const Text(
            'This will replace existing League Phase fixtures. Each Matchday splits 8 matches on Day 1 (starting today) and 8 matches on Day 2 (tomorrow).',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Run UCL Draw'),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
    }

    final rng = Random();
    final allEdges = <_DrawnFixturePair>[];
    bool relaxedCountry = false;

    for (int p = 1; p <= 4; p++) {
      var cycle = _findIntraPotCycle(
        pots[p]!,
        rng,
        enforceCountryProtection: true,
      );
      if (cycle == null) {
        relaxedCountry = true;
        cycle = _findIntraPotCycle(
          pots[p]!,
          rng,
          enforceCountryProtection: false,
        )!;
      }
      for (int i = 0; i < k; i++) {
        allEdges.add(_DrawnFixturePair(cycle[i].id, cycle[(i + 1) % k].id));
      }
    }

    for (int a = 1; a <= 4; a++) {
      for (int b = a + 1; b <= 4; b++) {
        final potA = pots[a]!;
        final potB = pots[b]!;

        var m1 = _findBipartiteMatching(
          potA,
          potB,
          rng,
          enforceCountryProtection: true,
          avoidDuplicateForeignCountry: false,
        );
        if (m1 == null) {
          relaxedCountry = true;
          m1 = _findBipartiteMatching(
            potA,
            potB,
            rng,
            enforceCountryProtection: false,
            avoidDuplicateForeignCountry: false,
          )!;
        }

        var m2 = _findBipartiteMatching(
          potA,
          potB,
          rng,
          forbiddenPairWithA: m1,
          enforceCountryProtection: true,
          avoidDuplicateForeignCountry: true,
        );
        m2 ??= _findBipartiteMatching(
          potA,
          potB,
          rng,
          forbiddenPairWithA: m1,
          enforceCountryProtection: true,
          avoidDuplicateForeignCountry: false,
        );
        if (m2 == null) {
          relaxedCountry = true;
          m2 = _findBipartiteMatching(
            potA,
            potB,
            rng,
            forbiddenPairWithA: m1,
            enforceCountryProtection: false,
            avoidDuplicateForeignCountry: false,
          )!;
        }

        for (int i = 0; i < k; i++) {
          allEdges.add(_DrawnFixturePair(potA[i].id, m1[i].id));
          allEdges.add(_DrawnFixturePair(m2[i].id, potA[i].id));
        }
      }
    }

    final scheduledMatchdays =
        _partitionIntoEightMatchdays(allEdges, teams.length, rng);

    if (scheduledMatchdays == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Draw solver hit a conflict—please tap Draw again.'),
          ),
        );
      }
      return;
    }

    final existingSnap = await _db.collection('matches').get();
    if (existingSnap.docs.isNotEmpty) {
      for (int i = 0; i < existingSnap.docs.length; i += 400) {
        final delBatch = _db.batch();
        for (final doc in existingSnap.docs.skip(i).take(400)) {
          delBatch.delete(doc.reference);
        }
        await delBatch.commit();
      }
    }

    final now = DateTime.now();
    final baseDay = DateTime(now.year, now.month, now.day, 20, 0);

    final writeBatch = _db.batch();
    for (int md = 1; md <= 8; md++) {
      final mdDay1 = baseDay.add(Duration(days: (md - 1) * 14));
      final mdDay2 = mdDay1.add(const Duration(days: 1));
      final pairs = scheduledMatchdays[md - 1];
      final firstHalfCount = (pairs.length / 2).ceil();

      for (int idx = 0; idx < pairs.length; idx++) {
        final pair = pairs[idx];
        final scheduledDate = idx < firstHalfCount ? mdDay1 : mdDay2;
        final docRef = _db.collection('matches').doc();
        writeBatch.set(docRef, {
          'homeTeamId': pair.homeId,
          'awayTeamId': pair.awayId,
          'homeScore': 0,
          'awayScore': 0,
          'homeAssists': 0,
          'awayAssists': 0,
          'homeChances': 0,
          'awayChances': 0,
          'homePenalties': 0,
          'awayPenalties': 0,
          'homeYellow': 0,
          'awayYellow': 0,
          'homeRed': 0,
          'awayRed': 0,
          'matchday': md,
          'status': MatchStatus.scheduled.name,
          'scheduledAt': Timestamp.fromDate(scheduledDate),
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
    }

    await writeBatch.commit();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 4),
          content: Text(
            relaxedCountry
                ? 'UCL Draw complete (${allEdges.length} fixtures: 8 on Day 1 + 8 on Day 2 per Matchday).'
                : 'UCL 4-Pot Draw complete (${allEdges.length} fixtures: 8 today + 8 tomorrow per Matchday) with country protection!',
          ),
        ),
      );
    }
  }

  Future<void> _setMatchdayDateTime(
    int matchday,
    List<MatchModel> allMatches,
  ) async {
    final mdMatches =
        allMatches.where((m) => m.matchday == matchday).toList()
          ..sort((a, b) {
            final tCmp = a.scheduledAt.compareTo(b.scheduledAt);
            return tCmp != 0 ? tCmp : a.id.compareTo(b.id);
          });
    if (mdMatches.isEmpty) return;

    final chosen = await _pickDateTime(mdMatches.first.scheduledAt);
    if (chosen == null) return;

    final nextDay = chosen.add(const Duration(days: 1));
    final firstHalfCount = (mdMatches.length / 2).ceil();

    final batch = _db.batch();
    for (int i = 0; i < mdMatches.length; i++) {
      final targetDate = i < firstHalfCount ? chosen : nextDay;
      batch.update(_db.collection('matches').doc(mdMatches[i].id), {
        'scheduledAt': Timestamp.fromDate(targetDate),
      });
    }
    await batch.commit();
  }

  KnockoutState _buildKnockoutState({
    required List<TeamStanding> standings,
    required List<TeamModel> teams,
    required Map<dynamic, dynamic> rawKo,
  }) {
    final drawn = (rawKo['drawn'] as bool?) ?? false;
    final rawSeeds = rawKo['seedOrder'];
    final seedMap = rawSeeds is Map ? rawSeeds : const {};
    final rawTies = rawKo['ties'];
    final tiesMap = rawTies is Map ? rawTies : const {};

    final now = DateTime.now();
    final defaultBase = DateTime(now.year, now.month, now.day, 20, 0);

    TeamModel? teamAtRank(int rank1Based) {
      if (rank1Based < 1 || rank1Based > standings.length) return null;
      return standings[rank1Based - 1].team;
    }

    TeamModel? resolveSlot(String slotKey, int fallbackRank) {
      if (drawn) {
        final savedId = (seedMap[slotKey] as String?) ?? '';
        final found = _teamById(teams, savedId);
        if (found != null) return found;
      }
      return teamAtRank(fallbackRank);
    }

    DateTime parseKoDate(dynamic val, DateTime fallback) {
      if (val is Timestamp) return val.toDate();
      if (val is int) return DateTime.fromMillisecondsSinceEpoch(val);
      return fallback;
    }

    KnockoutTieData makeTie({
      required String id,
      required String stage,
      required String label,
      String seedBadge = '',
      required TeamModel? teamA,
      required TeamModel? teamB,
      required String placeholderA,
      required String placeholderB,
      required DateTime fallbackLeg1,
      required DateTime fallbackLeg2,
      bool isSingleLeg = false,
    }) {
      final raw = tiesMap[id];
      final data = raw is Map ? raw : const {};
      return KnockoutTieData(
        id: id,
        stage: stage,
        label: label,
        seedBadge: seedBadge,
        teamA: teamA,
        teamB: teamB,
        placeholderA: placeholderA,
        placeholderB: placeholderB,
        leg1A: (data['leg1A'] as int?) ?? 0,
        leg1B: (data['leg1B'] as int?) ?? 0,
        leg2A: (data['leg2A'] as int?) ?? 0,
        leg2B: (data['leg2B'] as int?) ?? 0,
        status: (data['status'] as String?) ?? 'scheduled',
        penWinner: (data['penWinner'] as String?) ?? '',
        leg1At: parseKoDate(data['leg1At'], fallbackLeg1),
        leg2At: parseKoDate(data['leg2At'], fallbackLeg2),
        isSingleLeg: isSingleLeg,
      );
    }

    final poConfigs = <List<dynamic>>[
      ['po_1', 'PO 1', '#17/18 vs #15/16', 17, 16, '#17/#18', '#15/#16'],
      ['po_2', 'PO 2', '#23/24 vs #9/10', 23, 10, '#23/#24', '#9/#10'],
      ['po_3', 'PO 3', '#21/22 vs #11/12', 21, 12, '#21/#22', '#11/#12'],
      ['po_4', 'PO 4', '#19/20 vs #13/14', 19, 14, '#19/#20', '#13/#14'],
      ['po_5', 'PO 5', '#17/18 vs #15/16', 18, 15, '#17/#18', '#15/#16'],
      ['po_6', 'PO 6', '#23/24 vs #9/10', 24, 9, '#23/#24', '#9/#10'],
      ['po_7', 'PO 7', '#21/22 vs #11/12', 22, 11, '#21/#22', '#11/#12'],
      ['po_8', 'PO 8', '#19/20 vs #13/14', 20, 13, '#19/#20', '#13/#14'],
    ];

    final playoffs = <KnockoutTieData>[];
    for (int i = 0; i < poConfigs.length; i++) {
      final cfg = poConfigs[i];
      final id = cfg[0] as String;
      playoffs.add(
        makeTie(
          id: id,
          stage: 'Play-offs',
          label: cfg[1] as String,
          seedBadge: cfg[2] as String,
          teamA: resolveSlot('${id}_a', cfg[3] as int),
          teamB: resolveSlot('${id}_b', cfg[4] as int),
          placeholderA:
              drawn ? 'Seed ${cfg[5]}' : '#${cfg[3]} (${cfg[5]})',
          placeholderB:
              drawn ? 'Seed ${cfg[6]}' : '#${cfg[4]} (${cfg[6]})',
          fallbackLeg1: defaultBase.add(Duration(days: 112 + (i ~/ 4))),
          fallbackLeg2: defaultBase.add(Duration(days: 119 + (i ~/ 4))),
        ),
      );
    }

    final r16Seeds = <List<dynamic>>[
      ['r16_1', 'R16 1', '#1/2', 1, '#1/#2', 0],
      ['r16_2', 'R16 2', '#7/8', 7, '#7/#8', 1],
      ['r16_3', 'R16 3', '#5/6', 5, '#5/#6', 2],
      ['r16_4', 'R16 4', '#3/4', 3, '#3/#4', 3],
      ['r16_5', 'R16 5', '#1/2', 2, '#1/#2', 4],
      ['r16_6', 'R16 6', '#7/8', 8, '#7/#8', 5],
      ['r16_7', 'R16 7', '#5/6', 6, '#5/#6', 6],
      ['r16_8', 'R16 8', '#3/4', 4, '#3/#4', 7],
    ];

    final roundOf16 = <KnockoutTieData>[];
    for (int i = 0; i < r16Seeds.length; i++) {
      final cfg = r16Seeds[i];
      final id = cfg[0] as String;
      final feederPo = playoffs[cfg[5] as int];
      roundOf16.add(
        makeTie(
          id: id,
          stage: 'Round of 16',
          label: cfg[1] as String,
          seedBadge: cfg[2] as String,
          teamA: resolveSlot('${id}_a', cfg[3] as int),
          teamB: feederPo.winner,
          placeholderA:
              drawn ? 'Seed ${cfg[4]}' : '#${cfg[3]} (${cfg[4]})',
          placeholderB: 'Winner ${feederPo.label}',
          fallbackLeg1: defaultBase.add(Duration(days: 133 + (i ~/ 4))),
          fallbackLeg2: defaultBase.add(Duration(days: 140 + (i ~/ 4))),
        ),
      );
    }

    final quarterFinals = List.generate(4, (i) {
      final f1 = roundOf16[i * 2];
      final f2 = roundOf16[i * 2 + 1];
      return makeTie(
        id: 'qf_${i + 1}',
        stage: 'Quarter-final',
        label: 'QF ${i + 1}',
        teamA: f1.winner,
        teamB: f2.winner,
        placeholderA: 'Winner ${f1.label}',
        placeholderB: 'Winner ${f2.label}',
        fallbackLeg1: defaultBase.add(Duration(days: 161 + (i ~/ 2))),
        fallbackLeg2: defaultBase.add(Duration(days: 168 + (i ~/ 2))),
      );
    });

    final semiFinals = List.generate(2, (i) {
      final f1 = quarterFinals[i * 2];
      final f2 = quarterFinals[i * 2 + 1];
      return makeTie(
        id: 'sf_${i + 1}',
        stage: 'Semi-final',
        label: 'SF ${i + 1}',
        teamA: f1.winner,
        teamB: f2.winner,
        placeholderA: 'Winner ${f1.label}',
        placeholderB: 'Winner ${f2.label}',
        fallbackLeg1: defaultBase.add(Duration(days: 182 + i)),
        fallbackLeg2: defaultBase.add(Duration(days: 189 + i)),
      );
    });

    final finalTie = makeTie(
      id: 'final',
      stage: 'Final',
      label: 'FINAL',
      teamA: semiFinals[0].winner,
      teamB: semiFinals[1].winner,
      placeholderA: 'Winner SF 1',
      placeholderB: 'Winner SF 2',
      fallbackLeg1: defaultBase.add(const Duration(days: 210)),
      fallbackLeg2: defaultBase.add(const Duration(days: 210)),
      isSingleLeg: true,
    );

    return KnockoutState(
      drawn: drawn,
      playoffs: playoffs,
      roundOf16: roundOf16,
      quarterFinals: quarterFinals,
      semiFinals: semiFinals,
      finalTie: finalTie,
    );
  }

  Future<void> _runSeededDraw(List<TeamStanding> standings) async {
    final rng = Random();
    List<int> pair(int a, int b) => rng.nextBool() ? [a, b] : [b, a];
    String idForRank(int r) =>
        (r < 1 || r > standings.length) ? '' : standings[r - 1].team.id;

    final p17 = pair(17, 18);
    final p15 = pair(15, 16);
    final p1 = pair(1, 2);
    final p23 = pair(23, 24);
    final p9 = pair(9, 10);
    final p7 = pair(7, 8);
    final p21 = pair(21, 22);
    final p11 = pair(11, 12);
    final p5 = pair(5, 6);
    final p19 = pair(19, 20);
    final p13 = pair(13, 14);
    final p3 = pair(3, 4);

    final seedOrder = <String, String>{
      'po_1_a': idForRank(p17[0]),
      'po_1_b': idForRank(p15[0]),
      'po_5_a': idForRank(p17[1]),
      'po_5_b': idForRank(p15[1]),
      'r16_1_a': idForRank(p1[0]),
      'r16_5_a': idForRank(p1[1]),
      'po_2_a': idForRank(p23[0]),
      'po_2_b': idForRank(p9[0]),
      'po_6_a': idForRank(p23[1]),
      'po_6_b': idForRank(p9[1]),
      'r16_2_a': idForRank(p7[0]),
      'r16_6_a': idForRank(p7[1]),
      'po_3_a': idForRank(p21[0]),
      'po_3_b': idForRank(p11[0]),
      'po_7_a': idForRank(p21[1]),
      'po_7_b': idForRank(p11[1]),
      'r16_3_a': idForRank(p5[0]),
      'r16_7_a': idForRank(p5[1]),
      'po_4_a': idForRank(p19[0]),
      'po_4_b': idForRank(p13[0]),
      'po_8_a': idForRank(p19[1]),
      'po_8_b': idForRank(p13[1]),
      'r16_4_a': idForRank(p3[0]),
      'r16_8_a': idForRank(p3[1]),
    };

    await _db.collection('settings').doc('knockout').set({
      'drawn': true,
      'seedOrder': seedOrder,
      'ties': <String, dynamic>{},
    });
  }

  Future<void> _resetKnockoutBracket() async {
    await _db.collection('settings').doc('knockout').set({
      'drawn': false,
      'seedOrder': <String, dynamic>{},
      'ties': <String, dynamic>{},
    });
  }

  Future<void> _updateKnockoutLegDate(
    KnockoutTieData tie,
    int legNumber,
  ) async {
    final initial = legNumber == 1 ? tie.leg1At : tie.leg2At;
    final chosen = await _pickDateTime(initial);
    if (chosen == null) return;

    await _db.collection('settings').doc('knockout').set({
      'ties': {
        tie.id: {
          legNumber == 1 ? 'leg1At' : 'leg2At': Timestamp.fromDate(chosen),
        },
      },
    }, SetOptions(merge: true));
  }

  Future<void> _updateKnockoutTieFields(
    String tieId,
    JsonMap fields,
  ) async {
    await _db.collection('settings').doc('knockout').set({
      'ties': {tieId: fields},
    }, SetOptions(merge: true));
  }

  void _openKnockoutTieEditor(KnockoutTieData tie) {
    int leg1A = tie.leg1A;
    int leg1B = tie.leg1B;
    int leg2A = tie.leg2A;
    int leg2B = tie.leg2B;
    String status = tie.status;
    String penWinner = tie.penWinner;
    DateTime leg1At = tie.leg1At;
    DateTime leg2At = tie.leg2At;

    final nameA = tie.teamA?.name ?? tie.placeholderA;
    final nameB = tie.teamB?.name ?? tie.placeholderB;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final aggA = tie.isSingleLeg ? leg1A : (leg1A + leg2A);
          final aggB = tie.isSingleLeg ? leg1B : (leg1B + leg2B);
          final isTiedAgg = aggA == aggB;

          return AlertDialog(
            title: Text('${tie.stage} • ${tie.label}'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$nameA  vs  $nameB',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: status,
                    decoration: const InputDecoration(
                      labelText: 'Tie Status',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'scheduled',
                        child: Text('Scheduled'),
                      ),
                      DropdownMenuItem(value: 'live', child: Text('Live')),
                      DropdownMenuItem(
                        value: 'finished',
                        child: Text('Finished (Advances Winner)'),
                      ),
                    ],
                    onChanged: (val) {
                      if (val != null) setDialogState(() => status = val);
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        tie.isSingleLeg ? 'Final Score' : '1st Leg',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      OutlinedButton.icon(
                        onPressed: () async {
                          final chosen = await _pickDateTime(leg1At);
                          if (chosen != null) {
                            setDialogState(() => leg1At = chosen);
                          }
                        },
                        icon: const Icon(Icons.calendar_month, size: 15),
                        label: Text(
                          _formatShortDateTime(leg1At),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _KnockoutScoreStepperRow(
                    label: nameA,
                    value: leg1A,
                    onMinus: () {
                      if (leg1A > 0) setDialogState(() => leg1A--);
                    },
                    onPlus: () => setDialogState(() => leg1A++),
                  ),
                  const SizedBox(height: 6),
                  _KnockoutScoreStepperRow(
                    label: nameB,
                    value: leg1B,
                    onMinus: () {
                      if (leg1B > 0) setDialogState(() => leg1B--);
                    },
                    onPlus: () => setDialogState(() => leg1B++),
                  ),
                  if (!tie.isSingleLeg) ...[
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '2nd Leg',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        OutlinedButton.icon(
                          onPressed: () async {
                            final chosen = await _pickDateTime(leg2At);
                            if (chosen != null) {
                              setDialogState(() => leg2At = chosen);
                            }
                          },
                          icon: const Icon(Icons.calendar_month, size: 15),
                          label: Text(
                            _formatShortDateTime(leg2At),
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    _KnockoutScoreStepperRow(
                      label: nameA,
                      value: leg2A,
                      onMinus: () {
                        if (leg2A > 0) setDialogState(() => leg2A--);
                      },
                      onPlus: () => setDialogState(() => leg2A++),
                    ),
                    const SizedBox(height: 6),
                    _KnockoutScoreStepperRow(
                      label: nameB,
                      value: leg2B,
                      onMinus: () {
                        if (leg2B > 0) setDialogState(() => leg2B--);
                      },
                      onPlus: () => setDialogState(() => leg2B++),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Aggregate: $aggA - $aggB',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                  if (isTiedAgg) ...[
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: penWinner,
                      decoration: const InputDecoration(
                        labelText: 'Penalty / Extra-Time Winner',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: [
                        const DropdownMenuItem(
                          value: '',
                          child: Text('None selected yet'),
                        ),
                        DropdownMenuItem(
                          value: 'A',
                          child: Text('$nameA (Penalties)'),
                        ),
                        DropdownMenuItem(
                          value: 'B',
                          child: Text('$nameB (Penalties)'),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) setDialogState(() => penWinner = val);
                      },
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  await _updateKnockoutTieFields(tie.id, {
                    'leg1A': leg1A,
                    'leg1B': leg1B,
                    'leg2A': leg2A,
                    'leg2B': leg2B,
                    'status': status,
                    'penWinner': isTiedAgg ? penWinner : '',
                    'leg1At': Timestamp.fromDate(leg1At),
                    'leg2At': Timestamp.fromDate(leg2At),
                  });
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _editLeagueNameDialog(String currentName) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Competition Name'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'e.g. ELITECUP',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final text = controller.text.trim();
              if (text.isNotEmpty) {
                await _db
                    .collection('settings')
                    .doc('league')
                    .set({'name': text}, SetOptions(merge: true));
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _openTeamFormDialog({
    TeamModel? existingTeam,
    List<TeamModel> allTeams = const [],
  }) {
    final nameCtrl = TextEditingController(text: existingTeam?.name ?? '');
    final countryCtrl =
        TextEditingController(text: existingTeam?.country ?? '');
    final logoCtrl = TextEditingController(text: existingTeam?.logoUrl ?? '');
    Color selectedColor = existingTeam?.color ?? _presetColors.first;

    int defaultPot = 1;
    if (existingTeam != null) {
      defaultPot = existingTeam.pot;
    } else if (allTeams.isNotEmpty) {
      int minCount = 9999;
      for (int p = 1; p <= 4; p++) {
        final cnt = allTeams.where((t) => t.pot == p).length;
        if (cnt < minCount) {
          minCount = cnt;
          defaultPot = p;
        }
      }
    }
    int selectedPot = defaultPot;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final previewTeam = TeamModel(
            id: 'preview',
            name: nameCtrl.text.trim().isEmpty ? 'FC' : nameCtrl.text.trim(),
            country: countryCtrl.text.trim(),
            pot: selectedPot,
            logoUrl: logoCtrl.text.trim(),
            color: selectedColor,
          );

          return AlertDialog(
            title: Text(existingTeam == null ? 'Add Team' : 'Edit Team'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: _TeamLogo(team: previewTeam, size: 56)),
                  const SizedBox(height: 14),
                  TextField(
                    controller: nameCtrl,
                    autofocus: existingTeam == null,
                    onChanged: (_) => setDialogState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Club / Team Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: countryCtrl,
                    textCapitalization: TextCapitalization.words,
                    onChanged: (_) => setDialogState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Country (for UCL Country Protection)',
                      hintText: 'e.g. Spain, England, Argentina',
                      prefixIcon: Icon(Icons.public, size: 20),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: _commonCountries.map((country) {
                      final isChosen =
                          countryCtrl.text.trim().toLowerCase() ==
                              country.toLowerCase();
                      return ChoiceChip(
                        label: Text(
                          country,
                          style: const TextStyle(fontSize: 11),
                        ),
                        selected: isChosen,
                        visualDensity: VisualDensity.compact,
                        onSelected: (_) {
                          setDialogState(() => countryCtrl.text = country);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'UEFA Draw Pot (2 matches vs each Pot)',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [1, 2, 3, 4].map((p) {
                      final isSelected = selectedPot == p;
                      final pColor = _potColor(p);
                      return ChoiceChip(
                        label: Text(
                          'Pot $p',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: isSelected ? pColor : null,
                          ),
                        ),
                        selected: isSelected,
                        selectedColor: pColor.withValues(alpha: 0.22),
                        side: BorderSide(
                          color: isSelected
                              ? pColor
                              : Theme.of(context).colorScheme.outlineVariant,
                        ),
                        onSelected: (_) =>
                            setDialogState(() => selectedPot = p),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: logoCtrl,
                    onChanged: (_) => setDialogState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Logo Image URL (optional)',
                      hintText: 'https://.../logo.png',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Badge Color',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _presetColors.map((color) {
                      final isSelected =
                          color.toARGB32() == selectedColor.toARGB32();
                      return GestureDetector(
                        onTap: () =>
                            setDialogState(() => selectedColor = color),
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(
                                    color:
                                        Theme.of(context).colorScheme.onSurface,
                                    width: 2.5,
                                  )
                                : null,
                          ),
                          child: isSelected
                              ? const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  final name = nameCtrl.text.trim();
                  if (name.isEmpty) return;

                  final payload = {
                    'name': name,
                    'country': countryCtrl.text.trim(),
                    'pot': selectedPot,
                    'logoUrl': logoCtrl.text.trim(),
                    'color': selectedColor.toARGB32(),
                  };

                  if (existingTeam == null) {
                    await _db.collection('teams').add(payload);
                  } else {
                    await _db
                        .collection('teams')
                        .doc(existingTeam.id)
                        .update(payload);
                  }
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: Text(existingTeam == null ? 'Add' : 'Save'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<DateTime?> _pickDateTime(DateTime initial) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2024),
      lastDate: DateTime(2032),
    );
    if (pickedDate == null || !mounted) return null;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (pickedTime == null) {
      return DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        initial.hour,
        initial.minute,
      );
    }
    return DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
  }

  void _addMatchDialog(List<TeamModel> teams) {
    if (teams.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least 2 teams first.')),
      );
      return;
    }

    String homeId = teams[0].id;
    String awayId = teams[1].id;
    int matchday = 1;
    MatchStatus status = MatchStatus.scheduled;
    final now = DateTime.now();
    DateTime scheduledAt = DateTime(now.year, now.month, now.day, 20, 0);

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add Single League Match'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  initialValue: matchday,
                  decoration: const InputDecoration(labelText: 'Matchday'),
                  items: List.generate(
                    8,
                    (i) => DropdownMenuItem(
                      value: i + 1,
                      child: Text('Matchday ${i + 1}'),
                    ),
                  ),
                  onChanged: (val) => setDialogState(() => matchday = val!),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: homeId,
                  decoration: const InputDecoration(labelText: 'Home Team'),
                  items: teams
                      .map(
                        (t) => DropdownMenuItem(
                          value: t.id,
                          child: Row(
                            children: [
                              _TeamLogo(team: t, size: 22),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  t.country.isNotEmpty
                                      ? '${t.name} (${t.country})'
                                      : t.name,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (val) => setDialogState(() => homeId = val!),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: awayId,
                  decoration: const InputDecoration(labelText: 'Away Team'),
                  items: teams
                      .map(
                        (t) => DropdownMenuItem(
                          value: t.id,
                          child: Row(
                            children: [
                              _TeamLogo(team: t, size: 22),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  t.country.isNotEmpty
                                      ? '${t.name} (${t.country})'
                                      : t.name,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (val) => setDialogState(() => awayId = val!),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<MatchStatus>(
                  initialValue: status,
                  decoration:
                      const InputDecoration(labelText: 'Initial Status'),
                  items: const [
                    DropdownMenuItem(
                      value: MatchStatus.scheduled,
                      child: Text('Scheduled'),
                    ),
                    DropdownMenuItem(
                      value: MatchStatus.live,
                      child: Text('Live'),
                    ),
                    DropdownMenuItem(
                      value: MatchStatus.finished,
                      child: Text('Finished'),
                    ),
                  ],
                  onChanged: (val) => setDialogState(() => status = val!),
                ),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  onPressed: () async {
                    final chosen = await _pickDateTime(scheduledAt);
                    if (chosen != null) {
                      setDialogState(() => scheduledAt = chosen);
                    }
                  },
                  icon: const Icon(Icons.schedule, size: 18),
                  label: Text(_formatShortDateTime(scheduledAt)),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (homeId == awayId) return;
                await _db.collection('matches').add({
                  'homeTeamId': homeId,
                  'awayTeamId': awayId,
                  'homeScore': 0,
                  'awayScore': 0,
                  'homeAssists': 0,
                  'awayAssists': 0,
                  'homeChances': 0,
                  'awayChances': 0,
                  'homePenalties': 0,
                  'awayPenalties': 0,
                  'homeYellow': 0,
                  'awayYellow': 0,
                  'homeRed': 0,
                  'awayRed': 0,
                  'matchday': matchday,
                  'status': status.name,
                  'scheduledAt': Timestamp.fromDate(scheduledAt),
                  'createdAt': FieldValue.serverTimestamp(),
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _deleteTeamAndMatches(TeamModel team) async {
    final batch = _db.batch();
    batch.delete(_db.collection('teams').doc(team.id));

    final homeMatches = await _db
        .collection('matches')
        .where('homeTeamId', isEqualTo: team.id)
        .get();
    for (final doc in homeMatches.docs) {
      batch.delete(doc.reference);
    }

    final awayMatches = await _db
        .collection('matches')
        .where('awayTeamId', isEqualTo: team.id)
        .get();
    for (final doc in awayMatches.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: _db.collection('settings').doc('league').snapshots(),
      builder: (context, leagueSnap) {
        final rawLeague = leagueSnap.data?.data();
        final leagueData = rawLeague is Map ? rawLeague : const {};
        final savedName = leagueData['name'] as String?;
        // The old default name saved in Firestore is replaced by the new one.
        const oldNames = ['Messi Cup 2026', "Messi's Tournament"];
        final leagueName = savedName == null || oldNames.contains(savedName)
            ? AppBrandConfig.appName
            : savedName;

        return StreamBuilder<QuerySnapshot>(
          stream: _db.collection('teams').orderBy('name').snapshots(),
          builder: (context, teamsSnap) {
            final teams = teamsSnap.data?.docs
                    .map((doc) => TeamModel.fromDoc(doc))
                    .toList() ??
                [];

            return StreamBuilder<QuerySnapshot>(
              stream: _db.collection('matches').snapshots(),
              builder: (context, matchesSnap) {
                final matches = matchesSnap.data?.docs
                        .map((doc) => MatchModel.fromDoc(doc))
                        .toList() ??
                    [];

                final standings = _computeStandings(teams, matches);

                return StreamBuilder<DocumentSnapshot>(
                  stream:
                      _db.collection('settings').doc('knockout').snapshots(),
                  builder: (context, koSnap) {
                    final rawKo = koSnap.data?.data();
                    final koData = rawKo is Map ? rawKo : const {};
                    final knockoutState = _buildKnockoutState(
                      standings: standings,
                      teams: teams,
                      rawKo: koData,
                    );

                    final snapshots = <AsyncSnapshot<Object?>>[
                      teamsSnap,
                      matchesSnap,
                      koSnap,
                    ];
                    final hasError = snapshots.any((snap) => snap.hasError);
                    final isLoading = snapshots.any((snap) => !snap.hasData);

                    return Scaffold(
                      backgroundColor: Colors.transparent,
                      appBar: AppBar(
                        title: Row(
                          children: [
                            _BrandLogoWidget(
                              size: 30,
                              primaryColor:
                                  Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(width: 10),
                            Flexible(
                              child: Text(
                                leagueName,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            if (_isAdmin)
                              IconButton(
                                icon: const Icon(Icons.edit, size: 18),
                                tooltip: 'Rename Competition',
                                onPressed: () =>
                                    _editLeagueNameDialog(leagueName),
                              ),
                          ],
                        ),
                        actions: [
                          if (_isAdmin)
                            Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: Chip(
                                label: const Text(
                                  'Admin',
                                  style: TextStyle(fontSize: 11),
                                ),
                                visualDensity: VisualDensity.compact,
                                backgroundColor: Theme.of(context)
                                    .colorScheme
                                    .primaryContainer,
                              ),
                            ),
                          IconButton(
                            tooltip: _isAdmin ? 'Sign out' : 'Admin login',
                            icon: Icon(
                              _isAdmin ? Icons.logout : Icons.lock_outline,
                            ),
                            onPressed: _isAdmin
                                ? () => FirebaseAuth.instance.signOut()
                                : _openAdminLogin,
                          ),
                          IconButton(
                            onPressed: widget.onToggleTheme,
                            icon: Icon(
                              widget.isDark
                                  ? Icons.light_mode
                                  : Icons.dark_mode,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Search team',
                            icon: const Icon(Icons.search),
                            onPressed: isLoading || hasError
                                ? null
                                : () async {
                                    final team = await showDialog<TeamModel>(
                                      context: context,
                                      builder: (_) =>
                                          _TeamSearchDialog(teams: teams),
                                    );
                                    if (team == null || !mounted) return;
                                    _openTeamDetailsSheet(
                                      team: team,
                                      allTeams: teams,
                                      allMatches: matches,
                                      standings: standings,
                                    );
                                  },
                          ),
                        ],
                      ),
                      floatingActionButton: _isAdmin &&
                              !isLoading &&
                              !hasError &&
                              (_selectedTab == 0 || _selectedTab == 3)
                          ? FloatingActionButton.extended(
                              onPressed: _selectedTab == 0
                                  ? () => _addMatchDialog(teams)
                                  : () => _openTeamFormDialog(allTeams: teams),
                              icon: const Icon(Icons.add),
                              label: Text(
                                _selectedTab == 0 ? 'Match' : 'Team',
                              ),
                            )
                          : null,
                      body: hasError
                          ? const Center(
                              child: Padding(
                                padding: EdgeInsets.all(24),
                                child: Text(
                                  'Could not load the tournament. '
                                  'Check your connection and refresh the page.',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            )
                          : isLoading
                              ? const Center(
                                  child: CircularProgressIndicator(),
                                )
                              : IndexedStack(
                        index: _selectedTab,
                        children: [
                          _MatchesTab(
                            qualificationNotes: _leagueQualificationNotes(
                              matches,
                              standings,
                            ),
                            matches: matches,
                            knockoutState: knockoutState,
                            teams: teams,
                            teamLookup: (id) => _teamById(teams, id),
                            isAdmin: _isAdmin,
                            onDrawUclMatches: () =>
                                _generateUclFourPotSchedule(
                              teams,
                              hasExistingMatches: matches.isNotEmpty,
                            ),
                            onSetMatchdayDate: (md) =>
                                _setMatchdayDateTime(md, matches),
                            onUpdateField: (id, data) =>
                                _db.collection('matches').doc(id).update(data),
                            onEditTime: (match) async {
                              final chosen =
                                  await _pickDateTime(match.scheduledAt);
                              if (chosen != null) {
                                await _db
                                    .collection('matches')
                                    .doc(match.id)
                                    .update({
                                  'scheduledAt': Timestamp.fromDate(chosen),
                                });
                              }
                            },
                            onDelete: (id) =>
                                _db.collection('matches').doc(id).delete(),
                            onEditKnockoutTie: _openKnockoutTieEditor,
                            onEditKnockoutLegDate: _updateKnockoutLegDate,
                          ),
                          _StandingsTab(
                            standings: standings,
                            onSelectTeam: (team) => _openTeamDetailsSheet(
                              team: team,
                              allTeams: teams,
                              allMatches: matches,
                              standings: standings,
                            ),
                          ),
                          _KnockoutTab(
                            state: knockoutState,
                            isAdmin: _isAdmin,
                            teamCount: standings.length,
                            onRunDraw: () => _runSeededDraw(standings),
                            onResetBracket: _resetKnockoutBracket,
                            onEditTie: _openKnockoutTieEditor,
                          ),
                          _TeamsTab(
                            teams: teams,
                            isAdmin: _isAdmin,
                            onSelectTeam: (team) => _openTeamDetailsSheet(
                              team: team,
                              allTeams: teams,
                              allMatches: matches,
                              standings: standings,
                            ),
                            onEdit: (team) => _openTeamFormDialog(
                              existingTeam: team,
                              allTeams: teams,
                            ),
                            onDelete: _deleteTeamAndMatches,
                            onAutoBalancePots: () => _autoBalancePots(teams),
                          ),
                          _StatsTab(
                            standings: standings,
                            matches: matches,
                            teamLookup: (id) => _teamById(teams, id),
                            onSelectTeam: (team) => _openTeamDetailsSheet(
                              team: team,
                              allTeams: teams,
                              allMatches: matches,
                              standings: standings,
                            ),
                          ),
                        ],
                      ),
                      bottomNavigationBar: NavigationBar(
                        selectedIndex: _selectedTab,
                        labelBehavior:
                            NavigationDestinationLabelBehavior.alwaysShow,
                        onDestinationSelected: (idx) =>
                            setState(() => _selectedTab = idx),
                        destinations: const [
                          NavigationDestination(
                            icon: Icon(Icons.sports_soccer_outlined),
                            selectedIcon: Icon(Icons.sports_soccer),
                            label: 'Matches',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.leaderboard_outlined),
                            selectedIcon: Icon(Icons.leaderboard),
                            label: 'Table',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.account_tree_outlined),
                            selectedIcon: Icon(Icons.account_tree),
                            label: 'Knockout',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.shield_outlined),
                            selectedIcon: Icon(Icons.shield),
                            label: 'Teams',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.bar_chart_outlined),
                            selectedIcon: Icon(Icons.bar_chart_rounded),
                            label: 'Stats',
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _StatBox({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w900,
            color: highlight ? primary : null,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _EmptyHistoryBox extends StatelessWidget {
  final String text;

  const _EmptyHistoryBox({required this.text});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12.5, color: colors.onSurfaceVariant),
      ),
    );
  }
}

class _TeamFixtureTile extends StatelessWidget {
  final MatchModel match;
  final String focusTeamId;
  final TeamModel? Function(String id) teamLookup;
  final bool isPlayed;

  const _TeamFixtureTile({
    required this.match,
    required this.focusTeamId,
    required this.teamLookup,
    required this.isPlayed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final home = teamLookup(match.homeTeamId) ??
        TeamModel(id: match.homeTeamId, name: 'Unknown');
    final away = teamLookup(match.awayTeamId) ??
        TeamModel(id: match.awayTeamId, name: 'Unknown');
    final isHome = match.homeTeamId == focusTeamId;
    final opponent = isHome ? away : home;

    String outcomeBadge = 'SCHED';
    Color badgeColor = colors.primary;

    if (isPlayed) {
      final myGoals = isHome ? match.homeScore : match.awayScore;
      final oppGoals = isHome ? match.awayScore : match.homeScore;
      if (match.status == MatchStatus.live) {
        outcomeBadge = 'LIVE';
        badgeColor = Colors.redAccent;
      } else if (myGoals > oppGoals) {
        outcomeBadge = 'W';
        badgeColor = const Color(0xFF34D399);
      } else if (myGoals < oppGoals) {
        outcomeBadge = 'L';
        badgeColor = Colors.redAccent;
      } else {
        outcomeBadge = 'D';
        badgeColor = Colors.amber;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              outcomeBadge,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w900,
                color: badgeColor,
              ),
            ),
          ),
          const SizedBox(width: 10),
          _TeamLogo(team: opponent, size: 24),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${isHome ? "vs" : "@"} ${opponent.name}',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                Text(
                  'MD ${match.matchday} • ${_formatShortDateTime(match.scheduledAt)}',
                  style: TextStyle(
                    fontSize: 11,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            isPlayed ? '${match.homeScore} - ${match.awayScore}' : 'vs',
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _TeamLogo extends StatelessWidget {
  final TeamModel team;
  final double size;

  const _TeamLogo({required this.team, this.size = 28});

  @override
  Widget build(BuildContext context) {
    if (team.logoUrl.isNotEmpty) {
      return SizedBox(
        width: size,
        height: size,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(size * 0.25),
          child: Image.network(
            team.logoUrl,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => _buildFallback(),
          ),
        ),
      );
    }
    return _buildFallback();
  }

  Widget _buildFallback() {
    final clean = team.name.trim();
    final initials = clean.isEmpty
        ? '?'
        : clean.substring(0, clean.length >= 2 ? 2 : 1).toUpperCase();

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: team.color.withValues(alpha: 0.22),
        shape: BoxShape.circle,
        border: Border.all(color: team.color, width: 1.5),
      ),
      child: Text(
        initials,
        style: TextStyle(
          fontSize: size * 0.36,
          fontWeight: FontWeight.w800,
          color: team.color,
        ),
      ),
    );
  }
}

class _StandingsTab extends StatelessWidget {
  final List<TeamStanding> standings;
  final void Function(TeamModel team) onSelectTeam;

  const _StandingsTab({
    required this.standings,
    required this.onSelectTeam,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (standings.isEmpty) {
      return const Center(child: Text('No teams in this league yet.'));
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 6,
          children: [
            _ZoneLegendChip(
              color: colors.primary,
              label: '1–8: Round of 16',
            ),
            const _ZoneLegendChip(
              color: Color(0xFF34D399),
              label: '9–16: Play-offs (Seeded)',
            ),
            const _ZoneLegendChip(
              color: Colors.amber,
              label: '17–24: Play-offs (Unseeded)',
            ),
            const _ZoneLegendChip(
              color: Colors.redAccent,
              label: '25–36: Eliminated',
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          color: colors.surfaceContainerLow.withValues(alpha: 0.85),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: colors.outlineVariant),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(colors),
                const Divider(height: 16),
                ...List.generate(standings.length, (index) {
                  return _buildRow(
                    context,
                    rank: index + 1,
                    row: standings[index],
                  );
                }),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Tap any club for stats, played & upcoming matches  •  Tiebreakers: 1. PTS • 2. GD • 3. GF • 4. Fair Play (YC = 1pt, RC = 3pts)',
          style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildHeader(ColorScheme colors) {
    final style = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: colors.onSurfaceVariant,
    );

    return Row(
      children: [
        SizedBox(width: 34, child: Text('#', style: style)),
        SizedBox(width: 195, child: Text('Club', style: style)),
        SizedBox(
          width: 38,
          child: Text('MP', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 30,
          child: Text('W', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 30,
          child: Text('D', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 30,
          child: Text('L', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 32,
          child: Text('GF', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 32,
          child: Text('GA', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 38,
          child: Text('GD', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 32,
          child: Text('YC', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 32,
          child: Text('RC', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 34,
          child: Text('FP', textAlign: TextAlign.center, style: style),
        ),
        SizedBox(
          width: 40,
          child: Text('PTS', textAlign: TextAlign.center, style: style),
        ),
      ],
    );
  }

  Widget _buildRow(
    BuildContext context, {
    required int rank,
    required TeamStanding row,
  }) {
    final colors = Theme.of(context).colorScheme;
    final gdText = row.goalDifference > 0
        ? '+${row.goalDifference}'
        : '${row.goalDifference}';

    Color rankColor;
    if (rank <= 8) {
      rankColor = colors.primary;
    } else if (rank <= 16) {
      rankColor = const Color(0xFF34D399);
    } else if (rank <= 24) {
      rankColor = Colors.amber;
    } else {
      rankColor = Colors.redAccent;
    }

    final pColor = _potColor(row.team.pot);

    return InkWell(
      onTap: () => onSelectTeam(row.team),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          children: [
            SizedBox(
              width: 34,
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 18,
                    decoration: BoxDecoration(
                      color: rankColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$rank',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: rankColor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 195,
              child: Row(
                children: [
                  _TeamLogo(team: row.team, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          row.team.name,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        if (row.team.country.isNotEmpty)
                          Text(
                            row.team.country,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1.5,
                    ),
                    decoration: BoxDecoration(
                      color: pColor.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      'P${row.team.pot}',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w800,
                        color: pColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
              ),
            ),
            SizedBox(
              width: 38,
              child: Text(
                '${row.played}/8',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: row.played == 8 ? FontWeight.bold : null,
                ),
              ),
            ),
            SizedBox(
              width: 30,
              child: Text('${row.won}', textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 30,
              child: Text('${row.drawn}', textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 30,
              child: Text('${row.lost}', textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 32,
              child: Text('${row.goalsFor}', textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 32,
              child: Text('${row.goalsAgainst}', textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 38,
              child: Text(gdText, textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 32,
              child: Text(
                '${row.yellowCards}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.amber),
              ),
            ),
            SizedBox(
              width: 32,
              child: Text(
                '${row.redCards}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),
            SizedBox(
              width: 34,
              child: Text(
                '${row.cardPoints}',
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.onSurfaceVariant),
              ),
            ),
            SizedBox(
              width: 40,
              child: Text(
                '${row.points}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: rankColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ZoneLegendChip extends StatelessWidget {
  final Color color;
  final String label;

  const _ZoneLegendChip({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _MatchesTab extends StatefulWidget {
  final Map<String, List<String>> qualificationNotes;
  final List<MatchModel> matches;
  final KnockoutState knockoutState;
  final List<TeamModel> teams;
  final TeamModel? Function(String id) teamLookup;
  final bool isAdmin;
  final Future<void> Function() onDrawUclMatches;
  final Future<void> Function(int matchday) onSetMatchdayDate;
  final Future<void> Function(String id, JsonMap data) onUpdateField;
  final Future<void> Function(MatchModel match) onEditTime;
  final Future<void> Function(String id) onDelete;
  final void Function(KnockoutTieData tie) onEditKnockoutTie;
  final Future<void> Function(KnockoutTieData tie, int legNumber)
      onEditKnockoutLegDate;

  const _MatchesTab({
    required this.qualificationNotes,
    required this.matches,
    required this.knockoutState,
    required this.teams,
    required this.teamLookup,
    required this.isAdmin,
    required this.onDrawUclMatches,
    required this.onSetMatchdayDate,
    required this.onUpdateField,
    required this.onEditTime,
    required this.onDelete,
    required this.onEditKnockoutTie,
    required this.onEditKnockoutLegDate,
  });

  @override
  State<_MatchesTab> createState() => _MatchesTabState();
}

class _MatchesTabState extends State<_MatchesTab> {
  String _stageFilter = 'all';
  final Set<String> _expandedMatchIds = <String>{};

  void _toggleExpanded(String key) {
    setState(() {
      if (_expandedMatchIds.contains(key)) {
        _expandedMatchIds.remove(key);
      } else {
        _expandedMatchIds.add(key);
      }
    });
  }

  Widget _buildTwoPerLineGrid(List<Widget> cards) {
    final rows = <Widget>[];
    for (int i = 0; i < cards.length; i += 2) {
      final hasSecond = i + 1 < cards.length;
      rows.add(
        Padding(
          padding: EdgeInsets.only(bottom: i + 2 >= cards.length ? 0 : 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: cards[i]),
              const SizedBox(width: 10),
              Expanded(
                child: hasSecond ? cards[i + 1] : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }

  Widget _buildLeagueMatchCard(MatchModel match) {
    final key = 'lg_${match.id}';
    return _MatchEditorCard(
      key: ValueKey(key),
      qualificationNotes: widget.qualificationNotes[match.id] ?? const [],
      match: match,
      homeTeam: widget.teamLookup(match.homeTeamId) ??
          TeamModel(id: match.homeTeamId, name: 'Unknown'),
      awayTeam: widget.teamLookup(match.awayTeamId) ??
          TeamModel(id: match.awayTeamId, name: 'Unknown'),
      isAdmin: widget.isAdmin,
      isExpanded: _expandedMatchIds.contains(key),
      onToggleExpand: () => _toggleExpanded(key),
      onUpdateField: (data) => widget.onUpdateField(match.id, data),
      onEditTime: () => widget.onEditTime(match),
      onDelete: () => widget.onDelete(match.id),
    );
  }

  Widget _buildKnockoutLegCard(_KnockoutLegItem item) {
    final key = 'ko_${item.tie.id}_leg${item.legNumber}';
    return _KnockoutScheduleCard(
      tie: item.tie,
      legNumber: item.legNumber,
      isAdmin: widget.isAdmin,
      isExpanded: _expandedMatchIds.contains(key),
      onToggleExpand: () => _toggleExpanded(key),
      onEditDate: () =>
          widget.onEditKnockoutLegDate(item.tie, item.legNumber),
      onOpenEditor: () => widget.onEditKnockoutTie(item.tie),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final p1 = widget.teams.where((t) => t.pot == 1).length;
    final p2 = widget.teams.where((t) => t.pot == 2).length;
    final p3 = widget.teams.where((t) => t.pot == 3).length;
    final p4 = widget.teams.where((t) => t.pot == 4).length;

    final Map<int, List<MatchModel>> mdGroups = {};
    if (_stageFilter == 'all' || _stageFilter == 'league') {
      for (final m in widget.matches) {
        mdGroups.putIfAbsent(m.matchday, () => []).add(m);
      }
    }
    final sortedMatchdays = mdGroups.keys.toList()..sort();

    final Map<DateTime, List<_KnockoutLegItem>> koDayGroups = {};
    if (_stageFilter == 'all' || _stageFilter == 'knockout') {
      for (final tie in widget.knockoutState.allTies) {
        final d1 = DateTime(tie.leg1At.year, tie.leg1At.month, tie.leg1At.day);
        koDayGroups.putIfAbsent(d1, () => []).add(
              _KnockoutLegItem(
                tie: tie,
                legNumber: 1,
                scheduledAt: tie.leg1At,
              ),
            );
        if (!tie.isSingleLeg) {
          final d2 =
              DateTime(tie.leg2At.year, tie.leg2At.month, tie.leg2At.day);
          koDayGroups.putIfAbsent(d2, () => []).add(
                _KnockoutLegItem(
                  tie: tie,
                  legNumber: 2,
                  scheduledAt: tie.leg2At,
                ),
              );
        }
      }
    }
    final sortedKoDays = koDayGroups.keys.toList()..sort();
    final availableMatchdays =
        widget.matches.map((m) => m.matchday).toSet().toList()..sort();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 92),
          children: [
            if (widget.isAdmin) ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      colors.primary.withValues(alpha: 0.16),
                      colors.surfaceContainerLow.withValues(alpha: 0.85),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: colors.primary.withValues(alpha: 0.45),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'UCL 4-Pot League Phase Draw (8 Today + 8 Tomorrow / MD)',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pots: P1 ($p1) • P2 ($p2) • P3 ($p3) • P4 ($p4). Each Matchday schedules 8 matches on Day 1 and 8 matches on Day 2.',
                      style: TextStyle(
                        fontSize: 12,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilledButton.icon(
                          onPressed: widget.onDrawUclMatches,
                          icon: const Icon(Icons.casino_outlined, size: 17),
                          label: Text(
                            widget.matches.isEmpty
                                ? 'Draw UCL 4-Pot Matches'
                                : 'Re-Draw UCL 4-Pot Matches',
                          ),
                        ),
                        ...availableMatchdays.map((md) {
                          return OutlinedButton.icon(
                            onPressed: () => widget.onSetMatchdayDate(md),
                            icon: const Icon(Icons.event, size: 15),
                            label: Text('MD $md Date'),
                          );
                        }),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: const Text('All Fixtures'),
                    selected: _stageFilter == 'all',
                    onSelected: (_) => setState(() => _stageFilter = 'all'),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text('League Phase (${widget.matches.length})'),
                    selected: _stageFilter == 'league',
                    onSelected: (_) =>
                        setState(() => _stageFilter = 'league'),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Knockout Legs'),
                    selected: _stageFilter == 'knockout',
                    onSelected: (_) =>
                        setState(() => _stageFilter = 'knockout'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (sortedMatchdays.isEmpty && sortedKoDays.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 48),
                child: Center(
                  child: Text('No fixtures in this view yet.'),
                ),
              ),
            ...sortedMatchdays.map((md) {
              final mdList = [...mdGroups[md]!]
                ..sort((a, b) {
                  final cmp = a.scheduledAt.compareTo(b.scheduledAt);
                  return cmp != 0 ? cmp : a.id.compareTo(b.id);
                });

              final Map<DateTime, List<MatchModel>> byDay = {};
              for (final m in mdList) {
                final dKey = DateTime(
                  m.scheduledAt.year,
                  m.scheduledAt.month,
                  m.scheduledAt.day,
                );
                byDay.putIfAbsent(dKey, () => []).add(m);
              }
              final mdDays = byDay.keys.toList()..sort();

              return Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: colors.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'MATCHDAY $md',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.8,
                                color: colors.onPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${mdList.length} Matches',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          if (widget.isAdmin)
                            TextButton.icon(
                              onPressed: () => widget.onSetMatchdayDate(md),
                              icon: const Icon(Icons.edit_calendar, size: 15),
                              label: const Text(
                                'Set Days',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...List.generate(mdDays.length, (dayIdx) {
                        final day = mdDays[dayIdx];
                        final dayMatches = byDay[day]!;
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: dayIdx == mdDays.length - 1 ? 0 : 14,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_today_rounded,
                                      size: 14,
                                      color: colors.primary,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      _formatFullDate(day),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colors.primary
                                            .withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        '${dayMatches.length} Matches',
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w800,
                                          color: colors.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _buildTwoPerLineGrid(
                                dayMatches
                                    .map(_buildLeagueMatchCard)
                                    .toList(),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              );
            }),
            ...sortedKoDays.map((day) {
              final items = koDayGroups[day]!
                ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
              return Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.account_tree_rounded,
                            size: 16,
                            color: colors.primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Knockout • ${_formatFullDate(day)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildTwoPerLineGrid(
                        items.map(_buildKnockoutLegCard).toList(),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _KnockoutScheduleCard extends StatelessWidget {
  final KnockoutTieData tie;
  final int legNumber;
  final bool isAdmin;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onEditDate;
  final VoidCallback onOpenEditor;

  const _KnockoutScheduleCard({
    required this.tie,
    required this.legNumber,
    required this.isAdmin,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onEditDate,
    required this.onOpenEditor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final legTime = legNumber == 1 ? tie.leg1At : tie.leg2At;
    final scoreA = legNumber == 1 ? tie.leg1A : tie.leg2A;
    final scoreB = legNumber == 1 ? tie.leg1B : tie.leg2B;
    final showScore = tie.status != 'scheduled';

    final homeTeam = legNumber == 1 ? tie.teamA : tie.teamB;
    final awayTeam = legNumber == 1 ? tie.teamB : tie.teamA;
    final homePlaceholder =
        legNumber == 1 ? tie.placeholderA : tie.placeholderB;
    final awayPlaceholder =
        legNumber == 1 ? tie.placeholderB : tie.placeholderA;
    final homeGoals = legNumber == 1 ? scoreA : scoreB;
    final awayGoals = legNumber == 1 ? scoreB : scoreA;

    final legBadge =
        tie.isSingleLeg ? 'FINAL' : '${tie.label} • L$legNumber';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isExpanded
            ? colors.surfaceContainerHighest.withValues(alpha: 0.96)
            : colors.surfaceContainerHigh.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isExpanded
              ? colors.primary
              : colors.primary.withValues(alpha: 0.45),
          width: isExpanded ? 1.5 : 1.0,
        ),
      ),
      child: InkWell(
        onTap: onToggleExpand,
        borderRadius: BorderRadius.circular(10),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 5,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          legBadge,
                          style: TextStyle(
                            color: colors.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: isAdmin ? onEditDate : null,
                        borderRadius: BorderRadius.circular(6),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: colors.outlineVariant),
                          ),
                          child: Text(
                            _formatClock(legTime),
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isAdmin)
                  IconButton(
                    onPressed: onOpenEditor,
                    icon: const Icon(Icons.scoreboard_outlined, size: 16),
                    constraints:
                        const BoxConstraints.tightFor(width: 26, height: 26),
                    padding: EdgeInsets.zero,
                  ),
                Icon(
                  isExpanded
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  size: 18,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ),
            const Divider(height: 10),
            _knockoutFixtureLine(
              context,
              team: homeTeam,
              placeholder: homePlaceholder,
              goals: homeGoals,
              showScore: showScore,
            ),
            const SizedBox(height: 6),
            _knockoutFixtureLine(
              context,
              team: awayTeam,
              placeholder: awayPlaceholder,
              goals: awayGoals,
              showScore: showScore,
            ),
            if (_knockoutLegSentences(tie, legNumber).isNotEmpty)
              _MatchSentences(
                sentences: _knockoutLegSentences(tie, legNumber),
              ),
            if (isExpanded && !tie.isSingleLeg) ...[
              const SizedBox(height: 8),
              Text(
                'Agg: ${tie.aggA} - ${tie.aggB}',
                style: TextStyle(
                  fontSize: 11,
                  color: colors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _knockoutFixtureLine(
    BuildContext context, {
    required TeamModel? team,
    required String placeholder,
    required int goals,
    required bool showScore,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        if (team != null)
          _TeamLogo(team: team, size: 20)
        else
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.surfaceContainerHighest,
              border: Border.all(color: colors.outlineVariant),
            ),
            child: const Icon(Icons.shield_outlined, size: 11),
          ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            team?.name ?? placeholder,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: team == null ? colors.onSurfaceVariant : null,
            ),
          ),
        ),
        Text(
          showScore ? '$goals' : '-',
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}

class _MatchEditorCard extends StatelessWidget {
  final List<String> qualificationNotes;
  final MatchModel match;
  final TeamModel homeTeam;
  final TeamModel awayTeam;
  final bool isAdmin;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final Future<void> Function(JsonMap data) onUpdateField;
  final VoidCallback onEditTime;
  final VoidCallback onDelete;

  const _MatchEditorCard({
    super.key,
    required this.qualificationNotes,
    required this.match,
    required this.homeTeam,
    required this.awayTeam,
    required this.isAdmin,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onUpdateField,
    required this.onEditTime,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isExpanded
            ? colors.surfaceContainerHighest.withValues(alpha: 0.96)
            : colors.surfaceContainerHigh.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isExpanded ? colors.primary : colors.outlineVariant,
          width: isExpanded ? 1.5 : 1.0,
        ),
      ),
      child: InkWell(
        onTap: onToggleExpand,
        borderRadius: BorderRadius.circular(10),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _buildStatusPill(),
                      InkWell(
                        onTap: isAdmin ? onEditTime : null,
                        borderRadius: BorderRadius.circular(6),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: colors.outlineVariant),
                          ),
                          child: Text(
                            _formatClock(match.scheduledAt),
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isAdmin) ...[
                  DropdownButton<MatchStatus>(
                    value: match.status,
                    underline: const SizedBox.shrink(),
                    isDense: true,
                    items: const [
                      DropdownMenuItem(
                        value: MatchStatus.scheduled,
                        child: Text('Sched', style: TextStyle(fontSize: 11)),
                      ),
                      DropdownMenuItem(
                        value: MatchStatus.live,
                        child: Text('Live', style: TextStyle(fontSize: 11)),
                      ),
                      DropdownMenuItem(
                        value: MatchStatus.finished,
                        child: Text('FT', style: TextStyle(fontSize: 11)),
                      ),
                    ],
                    onChanged: (val) {
                      if (val != null) onUpdateField({'status': val.name});
                    },
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      size: 16,
                      color: Colors.redAccent,
                    ),
                    constraints:
                        const BoxConstraints.tightFor(width: 24, height: 24),
                    padding: EdgeInsets.zero,
                    onPressed: onDelete,
                  ),
                ],
                Icon(
                  isExpanded
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  size: 18,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ),
            const Divider(height: 10),
            _TeamMatchLine(
              team: homeTeam,
              goals: match.homeScore,
              assists: match.homeAssists,
              chances: match.homeChances,
              penalties: match.homePenalties,
              yellows: match.homeYellow,
              reds: match.homeRed,
              isAdmin: isAdmin,
              showScore: match.status != MatchStatus.scheduled,
              onGoalDelta: (d) {
                if (match.homeScore + d >= 0) {
                  onUpdateField({'homeScore': match.homeScore + d});
                }
              },
              onAssistDelta: (d) {
                if (match.homeAssists + d >= 0) {
                  onUpdateField({'homeAssists': match.homeAssists + d});
                }
              },
              onChanceDelta: (d) {
                if (match.homeChances + d >= 0) {
                  onUpdateField({'homeChances': match.homeChances + d});
                }
              },
              onPenaltyDelta: (d) {
                if (match.homePenalties + d >= 0) {
                  onUpdateField({'homePenalties': match.homePenalties + d});
                }
              },
              onYellowDelta: (d) {
                if (match.homeYellow + d >= 0) {
                  onUpdateField({'homeYellow': match.homeYellow + d});
                }
              },
              onRedDelta: (d) {
                if (match.homeRed + d >= 0) {
                  onUpdateField({'homeRed': match.homeRed + d});
                }
              },
            ),
            const SizedBox(height: 8),
            _TeamMatchLine(
              team: awayTeam,
              goals: match.awayScore,
              assists: match.awayAssists,
              chances: match.awayChances,
              penalties: match.awayPenalties,
              yellows: match.awayYellow,
              reds: match.awayRed,
              isAdmin: isAdmin,
              showScore: match.status != MatchStatus.scheduled,
              onGoalDelta: (d) {
                if (match.awayScore + d >= 0) {
                  onUpdateField({'awayScore': match.awayScore + d});
                }
              },
              onAssistDelta: (d) {
                if (match.awayAssists + d >= 0) {
                  onUpdateField({'awayAssists': match.awayAssists + d});
                }
              },
              onChanceDelta: (d) {
                if (match.awayChances + d >= 0) {
                  onUpdateField({'awayChances': match.awayChances + d});
                }
              },
              onPenaltyDelta: (d) {
                if (match.awayPenalties + d >= 0) {
                  onUpdateField({'awayPenalties': match.awayPenalties + d});
                }
              },
              onYellowDelta: (d) {
                if (match.awayYellow + d >= 0) {
                  onUpdateField({'awayYellow': match.awayYellow + d});
                }
              },
              onRedDelta: (d) {
                if (match.awayRed + d >= 0) {
                  onUpdateField({'awayRed': match.awayRed + d});
                }
              },
            ),
            if (match.status == MatchStatus.finished) ...[
              _MatchSentences(
                sentences: [
                  _leagueResultSentence(match, homeTeam.name, awayTeam.name),
                  ...qualificationNotes,
                ],
              ),
            ],
            if (isExpanded) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: Column(
                  children: [
                    _MatchDetailStatRow(
                      label: 'Goals',
                      homeVal: '${match.homeScore}',
                      awayVal: '${match.awayScore}',
                    ),
                    const SizedBox(height: 4),
                    _MatchDetailStatRow(
                      label: 'Assists',
                      homeVal: '${match.homeAssists}',
                      awayVal: '${match.awayAssists}',
                      accentColor: const Color(0xFF34D399),
                    ),
                    const SizedBox(height: 4),
                    _MatchDetailStatRow(
                      label: 'Chances',
                      homeVal: '${match.homeChances}',
                      awayVal: '${match.awayChances}',
                      accentColor: const Color(0xFFA78BFA),
                    ),
                    const SizedBox(height: 4),
                    _MatchDetailStatRow(
                      label: 'Penalties',
                      homeVal: '${match.homePenalties}',
                      awayVal: '${match.awayPenalties}',
                      accentColor: const Color(0xFF2DD4BF),
                    ),
                    const SizedBox(height: 4),
                    _MatchDetailStatRow(
                      label: 'Yellows',
                      homeVal: '${match.homeYellow}',
                      awayVal: '${match.awayYellow}',
                      accentColor: Colors.amber,
                    ),
                    const SizedBox(height: 4),
                    _MatchDetailStatRow(
                      label: 'Reds',
                      homeVal: '${match.homeRed}',
                      awayVal: '${match.awayRed}',
                      accentColor: Colors.redAccent,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusPill() {
    switch (match.status) {
      case MatchStatus.live:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.redAccent.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text(
            'LIVE',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 9.5,
            ),
          ),
        );
      case MatchStatus.finished:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: const Color(0xFF34D399).withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text(
            'FT',
            style: TextStyle(
              color: Color(0xFF34D399),
              fontWeight: FontWeight.bold,
              fontSize: 9.5,
            ),
          ),
        );
      case MatchStatus.scheduled:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.lightBlueAccent.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text(
            'SCHED',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 9.5),
          ),
        );
    }
  }
}

class _MatchDetailStatRow extends StatelessWidget {
  final String label;
  final String homeVal;
  final String awayVal;
  final Color? accentColor;

  const _MatchDetailStatRow({
    required this.label,
    required this.homeVal,
    required this.awayVal,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = accentColor ?? Theme.of(context).colorScheme.primary;
    return Row(
      children: [
        SizedBox(
          width: 26,
          child: Text(
            homeVal,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 12,
              color: color,
            ),
          ),
        ),
        Expanded(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(
          width: 26,
          child: Text(
            awayVal,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 12,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class _TeamMatchLine extends StatelessWidget {
  final TeamModel team;
  final int goals;
  final int assists;
  final int chances;
  final int penalties;
  final int yellows;
  final int reds;
  final bool isAdmin;
  final bool showScore;
  final void Function(int delta) onGoalDelta;
  final void Function(int delta) onAssistDelta;
  final void Function(int delta) onChanceDelta;
  final void Function(int delta) onPenaltyDelta;
  final void Function(int delta) onYellowDelta;
  final void Function(int delta) onRedDelta;

  const _TeamMatchLine({
    required this.team,
    required this.goals,
    required this.assists,
    required this.chances,
    required this.penalties,
    required this.yellows,
    required this.reds,
    required this.isAdmin,
    required this.showScore,
    required this.onGoalDelta,
    required this.onAssistDelta,
    required this.onChanceDelta,
    required this.onPenaltyDelta,
    required this.onYellowDelta,
    required this.onRedDelta,
  });

  @override
  Widget build(BuildContext context) {
    final pColor = _potColor(team.pot);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _TeamLogo(team: team, size: 22),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                team.name,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13.5,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: pColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'P${team.pot}',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  color: pColor,
                ),
              ),
            ),
            if (!isAdmin) ...[
              if (yellows > 0) ...[
                const SizedBox(width: 4),
                _CardBadge(count: yellows, color: Colors.amber),
              ],
              if (reds > 0) ...[
                const SizedBox(width: 4),
                _CardBadge(count: reds, color: Colors.redAccent),
              ],
              const SizedBox(width: 8),
              Text(
                showScore ? '$goals' : '-',
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
            ],
          ],
        ),
        if (isAdmin) ...[
          const SizedBox(height: 5),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: [
              _MiniStepper(
                label: 'G',
                value: goals,
                badgeColor: Theme.of(context).colorScheme.primary,
                onMinus: () => onGoalDelta(-1),
                onPlus: () => onGoalDelta(1),
              ),
              _MiniStepper(
                label: 'Ast',
                value: assists,
                badgeColor: const Color(0xFF34D399),
                onMinus: () => onAssistDelta(-1),
                onPlus: () => onAssistDelta(1),
              ),
              _MiniStepper(
                label: 'Chc',
                value: chances,
                badgeColor: const Color(0xFFA78BFA),
                onMinus: () => onChanceDelta(-1),
                onPlus: () => onChanceDelta(1),
              ),
              _MiniStepper(
                label: 'Pen',
                value: penalties,
                badgeColor: const Color(0xFF2DD4BF),
                onMinus: () => onPenaltyDelta(-1),
                onPlus: () => onPenaltyDelta(1),
              ),
              _MiniStepper(
                label: 'YC',
                value: yellows,
                badgeColor: Colors.amber,
                onMinus: () => onYellowDelta(-1),
                onPlus: () => onYellowDelta(1),
              ),
              _MiniStepper(
                label: 'RC',
                value: reds,
                badgeColor: Colors.redAccent,
                onMinus: () => onRedDelta(-1),
                onPlus: () => onRedDelta(1),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _MiniStepper extends StatelessWidget {
  final String label;
  final int value;
  final Color badgeColor;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const _MiniStepper({
    required this.label,
    required this.value,
    required this.badgeColor,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 10,
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 10.5)),
          IconButton(
            onPressed: onMinus,
            icon: const Icon(Icons.remove, size: 12),
            constraints: const BoxConstraints.tightFor(width: 22, height: 22),
            padding: EdgeInsets.zero,
          ),
          Text(
            '$value',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5),
          ),
          IconButton(
            onPressed: onPlus,
            icon: const Icon(Icons.add, size: 12),
            constraints: const BoxConstraints.tightFor(width: 22, height: 22),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}

class _CardBadge extends StatelessWidget {
  final int count;
  final Color color;

  const _CardBadge({required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 2),
        Text(
          '$count',
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _TeamsTab extends StatefulWidget {
  final List<TeamModel> teams;
  final bool isAdmin;
  final void Function(TeamModel team) onSelectTeam;
  final void Function(TeamModel team) onEdit;
  final void Function(TeamModel team) onDelete;
  final Future<void> Function() onAutoBalancePots;

  const _TeamsTab({
    required this.teams,
    required this.isAdmin,
    required this.onSelectTeam,
    required this.onEdit,
    required this.onDelete,
    required this.onAutoBalancePots,
  });

  @override
  State<_TeamsTab> createState() => _TeamsTabState();
}

class _TeamsTabState extends State<_TeamsTab> {
  int _selectedPotFilter = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (widget.teams.isEmpty) {
      return const Center(
        child: Text('Tap + Team to add your first club with Country & Pot.'),
      );
    }

    final potCounts = <int, int>{
      1: widget.teams.where((t) => t.pot == 1).length,
      2: widget.teams.where((t) => t.pot == 2).length,
      3: widget.teams.where((t) => t.pot == 3).length,
      4: widget.teams.where((t) => t.pot == 4).length,
    };

    final potsToDisplay =
        _selectedPotFilter == 0 ? [1, 2, 3, 4] : [_selectedPotFilter];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 88),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'UEFA Draw Pots (${widget.teams.length} Clubs)',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                  if (widget.isAdmin)
                    TextButton.icon(
                      onPressed: widget.onAutoBalancePots,
                      icon: const Icon(Icons.balance_rounded, size: 16),
                      label: const Text(
                        'Auto-Split 4 Pots',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: Text('All (${widget.teams.length})'),
                      selected: _selectedPotFilter == 0,
                      onSelected: (_) =>
                          setState(() => _selectedPotFilter = 0),
                    ),
                    const SizedBox(width: 8),
                    ...[1, 2, 3, 4].map((p) {
                      final pColor = _potColor(p);
                      final isSel = _selectedPotFilter == p;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(
                            'Pot $p (${potCounts[p]})',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: isSel ? pColor : null,
                            ),
                          ),
                          selected: isSel,
                          selectedColor: pColor.withValues(alpha: 0.2),
                          onSelected: (_) =>
                              setState(() => _selectedPotFilter = p),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...potsToDisplay.map((potNum) {
          final potTeams =
              widget.teams.where((t) => t.pot == potNum).toList();
          final pColor = _potColor(potNum);

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: pColor.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: pColor.withValues(alpha: 0.55),
                        ),
                      ),
                      child: Text(
                        'POT $potNum',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.8,
                          color: pColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '${potTeams.length} ${potTeams.length == 1 ? 'Club' : 'Clubs'}',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (potTeams.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Text(
                      'No clubs assigned to Pot $potNum yet.',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  )
                else
                  ...potTeams.map((team) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        elevation: 0,
                        margin: EdgeInsets.zero,
                        color:
                            colors.surfaceContainerLow.withValues(alpha: 0.88),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(color: colors.outlineVariant),
                        ),
                        child: ListTile(
                          onTap: () => widget.onSelectTeam(team),
                          leading: _TeamLogo(team: team, size: 40),
                          title: Text(
                            team.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Row(
                            children: [
                              Icon(
                                Icons.public,
                                size: 13,
                                color: colors.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                team.country.isNotEmpty
                                    ? team.country
                                    : 'No country set',
                                style: const TextStyle(fontSize: 12),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 1,
                                ),
                                decoration: BoxDecoration(
                                  color: pColor.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Pot ${team.pot}',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    color: pColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          trailing: widget.isAdmin
                              ? Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined),
                                      onPressed: () => widget.onEdit(team),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.redAccent,
                                      ),
                                      onPressed: () => widget.onDelete(team),
                                    ),
                                  ],
                                )
                              : const Icon(Icons.chevron_right),
                        ),
                      ),
                    );
                  }),
              ],
            ),
          );
        }),
      ],
    );
  }
}

enum _StatCategory {
  bestAttack,
  bestDefense,
  mostConceded,
  mostAssists,
  mostChances,
  mostPenalties,
  cleanSheets,
  bestGoalDiff,
  mostWins,
  mostYellows,
  mostReds,
  mostCardPoints,
}

class _StatsTab extends StatefulWidget {
  final List<TeamStanding> standings;
  final List<MatchModel> matches;
  final TeamModel? Function(String id) teamLookup;
  final void Function(TeamModel team) onSelectTeam;

  const _StatsTab({
    required this.standings,
    required this.matches,
    required this.teamLookup,
    required this.onSelectTeam,
  });

  @override
  State<_StatsTab> createState() => _StatsTabState();
}

class _StatsTabState extends State<_StatsTab> {
  _StatCategory _selectedCategory = _StatCategory.bestAttack;

  Map<String, int> _computeCleanSheets() {
    final map = <String, int>{};
    for (final s in widget.standings) {
      map[s.team.id] = 0;
    }
    for (final m in widget.matches) {
      if (m.status == MatchStatus.scheduled) continue;
      if (m.awayScore == 0 && map.containsKey(m.homeTeamId)) {
        map[m.homeTeamId] = (map[m.homeTeamId] ?? 0) + 1;
      }
      if (m.homeScore == 0 && map.containsKey(m.awayTeamId)) {
        map[m.awayTeamId] = (map[m.awayTeamId] ?? 0) + 1;
      }
    }
    return map;
  }

  String _categoryTitle(_StatCategory cat) {
    switch (cat) {
      case _StatCategory.bestAttack:
        return 'Best Attack (Most Goals)';
      case _StatCategory.bestDefense:
        return 'Best Defense (Fewest Conceded)';
      case _StatCategory.mostConceded:
        return 'Most Goals Conceded';
      case _StatCategory.mostAssists:
        return 'Most Assists';
      case _StatCategory.mostChances:
        return 'Most Chances Created';
      case _StatCategory.mostPenalties:
        return 'Most Penalties';
      case _StatCategory.cleanSheets:
        return 'Most Clean Sheets';
      case _StatCategory.bestGoalDiff:
        return 'Best Goal Difference';
      case _StatCategory.mostWins:
        return 'Most Wins';
      case _StatCategory.mostYellows:
        return 'Most Yellow Cards';
      case _StatCategory.mostReds:
        return 'Most Red Cards';
      case _StatCategory.mostCardPoints:
        return 'Most Card Points';
    }
  }

  String _categoryUnit(_StatCategory cat) {
    switch (cat) {
      case _StatCategory.bestAttack:
        return 'GF';
      case _StatCategory.bestDefense:
      case _StatCategory.mostConceded:
        return 'GA';
      case _StatCategory.mostAssists:
        return 'AST';
      case _StatCategory.mostChances:
        return 'CHC';
      case _StatCategory.mostPenalties:
        return 'PEN';
      case _StatCategory.cleanSheets:
        return 'CS';
      case _StatCategory.bestGoalDiff:
        return 'GD';
      case _StatCategory.mostWins:
        return 'W';
      case _StatCategory.mostYellows:
        return 'YC';
      case _StatCategory.mostReds:
        return 'RC';
      case _StatCategory.mostCardPoints:
        return 'FP';
    }
  }

  Color _categoryColor(_StatCategory cat, ColorScheme colors) {
    switch (cat) {
      case _StatCategory.bestAttack:
        return colors.primary;
      case _StatCategory.bestDefense:
      case _StatCategory.cleanSheets:
        return const Color(0xFF34D399);
      case _StatCategory.mostConceded:
      case _StatCategory.mostReds:
        return Colors.redAccent;
      case _StatCategory.mostAssists:
        return const Color(0xFF60A5FA);
      case _StatCategory.mostChances:
        return const Color(0xFFA78BFA);
      case _StatCategory.mostPenalties:
      case _StatCategory.bestGoalDiff:
      case _StatCategory.mostWins:
        return const Color(0xFF2DD4BF);
      case _StatCategory.mostYellows:
      case _StatCategory.mostCardPoints:
        return Colors.amber;
    }
  }

  int _statValue(
    TeamStanding row,
    _StatCategory cat,
    Map<String, int> cleanSheets,
  ) {
    switch (cat) {
      case _StatCategory.bestAttack:
        return row.goalsFor;
      case _StatCategory.bestDefense:
      case _StatCategory.mostConceded:
        return row.goalsAgainst;
      case _StatCategory.mostAssists:
        return row.assists;
      case _StatCategory.mostChances:
        return row.chancesCreated;
      case _StatCategory.mostPenalties:
        return row.penalties;
      case _StatCategory.cleanSheets:
        return cleanSheets[row.team.id] ?? 0;
      case _StatCategory.bestGoalDiff:
        return row.goalDifference;
      case _StatCategory.mostWins:
        return row.won;
      case _StatCategory.mostYellows:
        return row.yellowCards;
      case _StatCategory.mostReds:
        return row.redCards;
      case _StatCategory.mostCardPoints:
        return row.cardPoints;
    }
  }

  List<TeamStanding> _sortedForCategory(
    _StatCategory cat,
    Map<String, int> cleanSheets,
  ) {
    final list = [...widget.standings];
    list.sort((a, b) {
      if (cat == _StatCategory.bestDefense) {
        if (a.played == 0 && b.played > 0) return 1;
        if (b.played == 0 && a.played > 0) return -1;
        final gaCmp = a.goalsAgainst.compareTo(b.goalsAgainst);
        if (gaCmp != 0) return gaCmp;
        final csCmp = (cleanSheets[b.team.id] ?? 0)
            .compareTo(cleanSheets[a.team.id] ?? 0);
        if (csCmp != 0) return csCmp;
        return b.played.compareTo(a.played);
      }

      final valA = _statValue(a, cat, cleanSheets);
      final valB = _statValue(b, cat, cleanSheets);
      final cmp = valB.compareTo(valA);
      if (cmp != 0) return cmp;
      return a.team.name.compareTo(b.team.name);
    });
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (widget.standings.isEmpty) {
      return const Center(child: Text('No teams in this competition yet.'));
    }

    final cleanSheets = _computeCleanSheets();
    final playedMatches = widget.matches
        .where((m) => m.status != MatchStatus.scheduled)
        .toList();

    final totalGoals = playedMatches.fold<int>(
        0, (sum, m) => sum + m.homeScore + m.awayScore);
    final totalAssists = playedMatches.fold<int>(
        0, (sum, m) => sum + m.homeAssists + m.awayAssists);
    final totalChances = playedMatches.fold<int>(
        0, (sum, m) => sum + m.homeChances + m.awayChances);
    final totalPenalties = playedMatches.fold<int>(
        0, (sum, m) => sum + m.homePenalties + m.awayPenalties);
    final totalCards = playedMatches.fold<int>(
        0,
        (sum, m) =>
            sum + m.homeYellow + m.awayYellow + m.homeRed + m.awayRed);
    final goalsPerMatch = playedMatches.isEmpty
        ? '0.0'
        : (totalGoals / playedMatches.length).toStringAsFixed(1);

    final bestAttack =
        _sortedForCategory(_StatCategory.bestAttack, cleanSheets).first;
    final bestDefense =
        _sortedForCategory(_StatCategory.bestDefense, cleanSheets).first;
    final topAssists =
        _sortedForCategory(_StatCategory.mostAssists, cleanSheets).first;
    final topChances =
        _sortedForCategory(_StatCategory.mostChances, cleanSheets).first;
    final topPenalties =
        _sortedForCategory(_StatCategory.mostPenalties, cleanSheets).first;
    final topYellows =
        _sortedForCategory(_StatCategory.mostYellows, cleanSheets).first;
    final topReds =
        _sortedForCategory(_StatCategory.mostReds, cleanSheets).first;
    final mostConceded =
        _sortedForCategory(_StatCategory.mostConceded, cleanSheets).first;

    final rankedList = _sortedForCategory(_selectedCategory, cleanSheets);
    final activeColor = _categoryColor(_selectedCategory, colors);
    final unit = _categoryUnit(_selectedCategory);

    final maxVal = rankedList.isEmpty
        ? 1
        : rankedList
            .map((r) => _statValue(r, _selectedCategory, cleanSheets).abs())
            .reduce((a, b) => a > b ? a : b)
            .clamp(1, 999999);

    final topThrillers = [...playedMatches]
      ..sort(
        (a, b) =>
            (b.homeScore + b.awayScore).compareTo(a.homeScore + a.awayScore),
      );
    final topFiveThrillers = topThrillers.take(5).toList();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 40),
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colors.primary.withValues(alpha: 0.16),
                    colors.surfaceContainerLow.withValues(alpha: 0.85),
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: colors.primary.withValues(alpha: 0.42),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _StatBox(label: 'PLAYED', value: '${playedMatches.length}'),
                  _StatBox(
                    label: 'GOALS',
                    value: '$totalGoals',
                    highlight: true,
                  ),
                  _StatBox(
                    label: 'G/M',
                    value: goalsPerMatch,
                    highlight: true,
                  ),
                  _StatBox(label: 'ASSISTS', value: '$totalAssists'),
                  _StatBox(label: 'CHANCES', value: '$totalChances'),
                  _StatBox(label: 'PENS', value: '$totalPenalties'),
                  _StatBox(label: 'CARDS', value: '$totalCards'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width >= 820 ? 4 : 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio:
                  MediaQuery.of(context).size.width >= 820 ? 1.85 : 1.65,
              children: [
                _LeaderHighlightCard(
                  title: 'BEST ATTACK',
                  team: bestAttack.team,
                  statText:
                      '${bestAttack.goalsFor} GF (${bestAttack.goalsPerGame.toStringAsFixed(1)}/g)',
                  accent: colors.primary,
                  icon: Icons.local_fire_department_rounded,
                  onTap: () => setState(
                    () => _selectedCategory = _StatCategory.bestAttack,
                  ),
                ),
                _LeaderHighlightCard(
                  title: 'BEST DEFENSE',
                  team: bestDefense.team,
                  statText:
                      '${bestDefense.goalsAgainst} GA (${bestDefense.concededPerGame.toStringAsFixed(1)}/g)',
                  accent: const Color(0xFF34D399),
                  icon: Icons.security_rounded,
                  onTap: () => setState(
                    () => _selectedCategory = _StatCategory.bestDefense,
                  ),
                ),
                _LeaderHighlightCard(
                  title: 'MOST ASSISTS',
                  team: topAssists.team,
                  statText: '${topAssists.assists} Assists',
                  accent: const Color(0xFF60A5FA),
                  icon: Icons.handshake_rounded,
                  onTap: () => setState(
                    () => _selectedCategory = _StatCategory.mostAssists,
                  ),
                ),
                _LeaderHighlightCard(
                  title: 'MOST CHANCES',
                  team: topChances.team,
                  statText: '${topChances.chancesCreated} Created',
                  accent: const Color(0xFFA78BFA),
                  icon: Icons.bolt_rounded,
                  onTap: () => setState(
                    () => _selectedCategory = _StatCategory.mostChances,
                  ),
                ),
                _LeaderHighlightCard(
                  title: 'MOST PENALTIES',
                  team: topPenalties.team,
                  statText: '${topPenalties.penalties} Penalties',
                  accent: const Color(0xFF2DD4BF),
                  icon: Icons.sports_score_rounded,
                  onTap: () => setState(
                    () => _selectedCategory = _StatCategory.mostPenalties,
                  ),
                ),
                _LeaderHighlightCard(
                  title: 'MOST CONCEDED',
                  team: mostConceded.team,
                  statText: '${mostConceded.goalsAgainst} Conceded',
                  accent: Colors.redAccent,
                  icon: Icons.warning_amber_rounded,
                  onTap: () => setState(
                    () => _selectedCategory = _StatCategory.mostConceded,
                  ),
                ),
                _LeaderHighlightCard(
                  title: 'MOST YELLOWS',
                  team: topYellows.team,
                  statText: '${topYellows.yellowCards} Yellows',
                  accent: Colors.amber,
                  icon: Icons.style_rounded,
                  onTap: () => setState(
                    () => _selectedCategory = _StatCategory.mostYellows,
                  ),
                ),
                _LeaderHighlightCard(
                  title: 'MOST REDS',
                  team: topReds.team,
                  statText: '${topReds.redCards} Reds',
                  accent: Colors.redAccent,
                  icon: Icons.front_hand_rounded,
                  onTap: () => setState(
                    () => _selectedCategory = _StatCategory.mostReds,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _StatCategory.values.map((cat) {
                  final isSel = _selectedCategory == cat;
                  final cColor = _categoryColor(cat, colors);
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(
                        _categoryTitle(cat),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: isSel ? cColor : null,
                        ),
                      ),
                      selected: isSel,
                      selectedColor: cColor.withValues(alpha: 0.2),
                      onSelected: (_) =>
                          setState(() => _selectedCategory = cat),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow.withValues(alpha: 0.86),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          _categoryTitle(_selectedCategory),
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: activeColor.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          unit,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: activeColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(rankedList.length, (index) {
                    final row = rankedList[index];
                    final val = _statValue(row, _selectedCategory, cleanSheets);
                    final displayVal =
                        (_selectedCategory == _StatCategory.bestGoalDiff &&
                                val > 0)
                            ? '+$val'
                            : '$val';

                    final double ratio;
                    if (_selectedCategory == _StatCategory.bestDefense) {
                      ratio = row.played == 0
                          ? 0.0
                          : (1.0 - (val / (maxVal + 1))).clamp(0.15, 1.0);
                    } else {
                      ratio = val <= 0 ? 0.0 : (val / maxVal).clamp(0.0, 1.0);
                    }

                    return InkWell(
                      onTap: () => widget.onSelectTeam(row.team),
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  width: 28,
                                  child: Text(
                                    '#${index + 1}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12,
                                      color: index == 0
                                          ? activeColor
                                          : colors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                _TeamLogo(team: row.team, size: 24),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        row.team.name,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13.5,
                                        ),
                                      ),
                                      Text(
                                        '${row.played} MP • GF ${row.goalsFor} • GA ${row.goalsAgainst} • AST ${row.assists} • CHC ${row.chancesCreated} • PEN ${row.penalties} • YC ${row.yellowCards} • RC ${row.redCards}',
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  displayVal,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 15,
                                    color: activeColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: ratio,
                                minHeight: 5,
                                backgroundColor:
                                    colors.surfaceContainerHighest,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(activeColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            if (topFiveThrillers.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow.withValues(alpha: 0.86),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.whatshot_rounded,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Highest-Scoring Matches',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ...topFiveThrillers.map((m) {
                      final home = widget.teamLookup(m.homeTeamId) ??
                          TeamModel(id: m.homeTeamId, name: 'Unknown');
                      final away = widget.teamLookup(m.awayTeamId) ??
                          TeamModel(id: m.awayTeamId, name: 'Unknown');
                      final total = m.homeScore + m.awayScore;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: colors.primary.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'MD ${m.matchday}',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  color: colors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _TeamLogo(team: home, size: 20),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '${home.name}  ${m.homeScore} - ${m.awayScore}  ${away.name}',
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            _TeamLogo(team: away, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              '$total G',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w900,
                                color: colors.primary,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LeaderHighlightCard extends StatelessWidget {
  final String title;
  final TeamModel team;
  final String statText;
  final Color accent;
  final IconData icon;
  final VoidCallback onTap;

  const _LeaderHighlightCard({
    required this.title,
    required this.team,
    required this.statText,
    required this.accent,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow.withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: accent.withValues(alpha: 0.45)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.7,
                      color: accent,
                    ),
                  ),
                ),
                Icon(icon, size: 15, color: accent),
              ],
            ),
            Row(
              children: [
                _TeamLogo(team: team, size: 22),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    team.name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ),
            Text(
              statText,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 12.5,
                color: accent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KnockoutScoreStepperRow extends StatelessWidget {
  final String label;
  final int value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const _KnockoutScoreStepperRow({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13),
          ),
        ),
        IconButton(
          onPressed: onMinus,
          icon: const Icon(Icons.remove_circle_outline, size: 20),
          constraints: const BoxConstraints.tightFor(width: 32, height: 32),
          padding: EdgeInsets.zero,
        ),
        SizedBox(
          width: 24,
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
          ),
        ),
        IconButton(
          onPressed: onPlus,
          icon: const Icon(Icons.add_circle_outline, size: 20),
          constraints: const BoxConstraints.tightFor(width: 32, height: 32),
          padding: EdgeInsets.zero,
        ),
      ],
    );
  }
}

class _KnockoutTab extends StatelessWidget {
  final KnockoutState state;
  final bool isAdmin;
  final int teamCount;
  final VoidCallback onRunDraw;
  final VoidCallback onResetBracket;
  final void Function(KnockoutTieData tie) onEditTie;

  const _KnockoutTab({
    required this.state,
    required this.isAdmin,
    required this.teamCount,
    required this.onRunDraw,
    required this.onResetBracket,
    required this.onEditTie,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final champion = state.finalTie.winner;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                colors.primary.withValues(alpha: 0.18),
                colors.surfaceContainerLow.withValues(alpha: 0.85),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: colors.primary.withValues(alpha: 0.45),
              width: 1.2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.account_tree_rounded,
                      color: colors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          state.drawn
                              ? 'KNOCKOUT STAGE • DRAW LOCKED'
                              : 'KNOCKOUT STAGE • LIVE PREVIEW',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.1,
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          state.drawn
                              ? 'Automatic Bracket Progression Active'
                              : 'Seeded from Top 24 League Standings',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                isAdmin
                    ? 'Tap Run Seeded Draw to lock the #1–#24 pairings. Tap any tie card to set Leg 1 & Leg 2 dates and scores—winners advance automatically.'
                    : 'Winners automatically advance through the bracket tree as each two-legged tie finishes.',
                style: TextStyle(
                  fontSize: 12,
                  color: colors.onSurfaceVariant,
                ),
              ),
              if (isAdmin) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: onRunDraw,
                      icon: const Icon(Icons.casino_outlined, size: 18),
                      label: Text(
                        state.drawn ? 'Re-Run Seeded Draw' : 'Run Seeded Draw',
                      ),
                    ),
                    if (state.drawn)
                      OutlinedButton.icon(
                        onPressed: onResetBracket,
                        icon: const Icon(Icons.refresh, size: 18),
                        label: const Text('Reset to Live Table'),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
        if (champion != null) ...[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colors.primary.withValues(alpha: 0.28),
                  Colors.amber.withValues(alpha: 0.22),
                ],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.amber, width: 1.6),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.emoji_events_rounded,
                  color: Colors.amber,
                  size: 38,
                ),
                const SizedBox(width: 12),
                _TeamLogo(team: champion, size: 38),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ELITECUP CHAMPION',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                          color: Colors.amber,
                        ),
                      ),
                      Text(
                        champion.name,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
        const _KnockoutSectionHeader(
          badge: 'STAGE 1',
          title: 'Knockout Phase Play-offs',
          subtitle: 'Ranks 9–24 • 2 Legs • Winners reach Round of 16',
        ),
        const SizedBox(height: 12),
        Column(
          children: List.generate(4, (rowIndex) {
            final leftTie = state.playoffs[rowIndex * 2];
            final rightTie = state.playoffs[rowIndex * 2 + 1];

            return Padding(
              padding: EdgeInsets.only(bottom: rowIndex == 3 ? 0 : 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _PlayoffGridTieCard(
                      tie: leftTie,
                      isAdmin: isAdmin,
                      onTap: isAdmin ? () => onEditTie(leftTie) : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _PlayoffGridTieCard(
                      tie: rightTie,
                      isAdmin: isAdmin,
                      onTap: isAdmin ? () => onEditTie(rightTie) : null,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
        const SizedBox(height: 24),
        const _KnockoutSectionHeader(
          badge: 'STAGE 2',
          title: 'Road to the Final',
          subtitle: 'Round of 16 → Quarter-finals → Semi-finals → Final',
        ),
        const SizedBox(height: 12),
        _BracketTreeDiagram(
          state: state,
          isAdmin: isAdmin,
          onEditTie: onEditTie,
        ),
      ],
    );
  }
}

class _KnockoutSectionHeader extends StatelessWidget {
  final String badge;
  final String title;
  final String subtitle;

  const _KnockoutSectionHeader({
    required this.badge,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            badge,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
              color: colors.onPrimary,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 15.5,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11.5,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PlayoffGridTieCard extends StatelessWidget {
  final KnockoutTieData tie;
  final bool isAdmin;
  final VoidCallback? onTap;

  const _PlayoffGridTieCard({
    required this.tie,
    required this.isAdmin,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final winner = tie.winner;
    final isWinA = winner != null && tie.teamA?.id == winner.id;
    final isWinB = winner != null && tie.teamB?.id == winner.id;
    final showScores = tie.status != 'scheduled';

    Color statusColor;
    String statusText;
    if (tie.status == 'live') {
      statusColor = Colors.redAccent;
      statusText = 'LIVE';
    } else if (tie.status == 'finished') {
      statusColor = colors.primary;
      statusText = 'FT';
    } else {
      statusColor = colors.onSurfaceVariant;
      statusText = _formatShortDateTime(tie.leg1At).split(' • ').first;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colors.surfaceContainerHigh.withValues(alpha: 0.92),
              colors.surfaceContainerLow.withValues(alpha: 0.88),
            ],
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: tie.status == 'live'
                ? Colors.redAccent
                : (winner != null ? colors.primary : colors.outlineVariant),
            width: winner != null ? 1.5 : 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    tie.label,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: colors.primary,
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      statusText,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: statusColor,
                      ),
                    ),
                    if (isAdmin) ...[
                      const SizedBox(width: 3),
                      Icon(
                        Icons.edit_outlined,
                        size: 11,
                        color: colors.onSurfaceVariant,
                      ),
                    ],
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            _buildCompactTeamRow(
              context,
              team: tie.teamA,
              placeholder: tie.placeholderA,
              leg1: tie.leg1A,
              leg2: tie.leg2A,
              agg: tie.aggA,
              isWinner: isWinA,
              showScores: showScores,
              penTag: tie.penWinner == 'A',
            ),
            const SizedBox(height: 6),
            _buildCompactTeamRow(
              context,
              team: tie.teamB,
              placeholder: tie.placeholderB,
              leg1: tie.leg1B,
              leg2: tie.leg2B,
              agg: tie.aggB,
              isWinner: isWinB,
              showScores: showScores,
              penTag: tie.penWinner == 'B',
            ),
            if (winner != null) ...[
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  _qualificationSentence(tie) ?? '',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                    color: colors.primary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCompactTeamRow(
    BuildContext context, {
    required TeamModel? team,
    required String placeholder,
    required int leg1,
    required int leg2,
    required int agg,
    required bool isWinner,
    required bool showScores,
    required bool penTag,
  }) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        if (team != null)
          _TeamLogo(team: team, size: 17)
        else
          Container(
            width: 17,
            height: 17,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.surfaceContainerHighest,
              border: Border.all(color: colors.outlineVariant),
            ),
            child: const Icon(Icons.shield_outlined, size: 10),
          ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            team?.name ?? placeholder,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: isWinner ? FontWeight.w900 : FontWeight.w600,
              color: team == null
                  ? colors.onSurfaceVariant
                  : (isWinner ? colors.primary : null),
            ),
          ),
        ),
        if (showScores) ...[
          Text(
            '$leg1·$leg2 ',
            style: TextStyle(
              fontSize: 9.5,
              color: colors.onSurfaceVariant,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
            decoration: BoxDecoration(
              color: isWinner
                  ? colors.primary.withValues(alpha: 0.2)
                  : colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              penTag ? '$agg(P)' : '$agg',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                color: isWinner ? colors.primary : null,
              ),
            ),
          ),
        ] else
          Text(
            '-',
            style: TextStyle(fontSize: 11, color: colors.onSurfaceVariant),
          ),
      ],
    );
  }
}

class _BracketTreeDiagram extends StatelessWidget {
  final KnockoutState state;
  final bool isAdmin;
  final void Function(KnockoutTieData tie) onEditTie;

  const _BracketTreeDiagram({
    required this.state,
    required this.isAdmin,
    required this.onEditTie,
  });

  static const double _cardWidth = 230;
  static const double _cardHeight = 114;
  static const double _r16Gap = 14;
  static const double _connectorWidth = 34;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final r16Centers = List.generate(
      8,
      (i) => i * (_cardHeight + _r16Gap) + (_cardHeight / 2),
    );
    final totalHeight = (8 * _cardHeight) + (7 * _r16Gap);

    final qfCenters = List.generate(
      4,
      (i) => (r16Centers[i * 2] + r16Centers[i * 2 + 1]) / 2,
    );
    final sfCenters = List.generate(
      2,
      (i) => (qfCenters[i * 2] + qfCenters[i * 2 + 1]) / 2,
    );
    final finalCenters = [(sfCenters[0] + sfCenters[1]) / 2];

    Widget buildColumn(
      String title,
      List<KnockoutTieData> ties,
      List<double> centers,
    ) {
      return Column(
        children: [
          Container(
            width: _cardWidth,
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colors.primary.withValues(alpha: 0.2),
                  colors.surfaceContainerHighest,
                ],
              ),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: colors.primary.withValues(alpha: 0.4),
              ),
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 11.5,
                letterSpacing: 0.8,
                color: colors.primary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: _cardWidth,
            height: totalHeight,
            child: Stack(
              children: List.generate(ties.length, (i) {
                final tie = ties[i];
                return Positioned(
                  top: centers[i] - (_cardHeight / 2),
                  left: 0,
                  right: 0,
                  height: _cardHeight,
                  child: _BracketTieCard(
                    tie: tie,
                    isAdmin: isAdmin,
                    onTap: isAdmin ? () => onEditTie(tie) : null,
                  ),
                );
              }),
            ),
          ),
        ],
      );
    }

    Widget buildConnector(
      List<KnockoutTieData> leftTies,
      List<double> leftCenters,
      List<double> rightCenters,
    ) {
      return Padding(
        padding: const EdgeInsets.only(top: 42),
        child: CustomPaint(
          size: Size(_connectorWidth, totalHeight),
          painter: _BracketConnectorPainter(
            leftCenters: leftCenters,
            rightCenters: rightCenters,
            activeTop: List.generate(
              rightCenters.length,
              (i) => leftTies[i * 2].winner != null,
            ),
            activeBottom: List.generate(
              rightCenters.length,
              (i) => leftTies[i * 2 + 1].winner != null,
            ),
            baseColor: colors.outlineVariant,
            activeColor: colors.primary,
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.surfaceContainerLow.withValues(alpha: 0.82),
            colors.surfaceContainerHighest.withValues(alpha: 0.65),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildColumn('ROUND OF 16', state.roundOf16, r16Centers),
            buildConnector(state.roundOf16, r16Centers, qfCenters),
            buildColumn('QUARTER-FINALS', state.quarterFinals, qfCenters),
            buildConnector(state.quarterFinals, qfCenters, sfCenters),
            buildColumn('SEMI-FINALS', state.semiFinals, sfCenters),
            buildConnector(state.semiFinals, sfCenters, finalCenters),
            buildColumn('FINAL (1 LEG)', [state.finalTie], finalCenters),
          ],
        ),
      ),
    );
  }
}

class _BracketConnectorPainter extends CustomPainter {
  final List<double> leftCenters;
  final List<double> rightCenters;
  final List<bool> activeTop;
  final List<bool> activeBottom;
  final Color baseColor;
  final Color activeColor;

  _BracketConnectorPainter({
    required this.leftCenters,
    required this.rightCenters,
    required this.activeTop,
    required this.activeBottom,
    required this.baseColor,
    required this.activeColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final basePaint = Paint()
      ..color = baseColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke;

    final midX = size.width / 2;

    for (int i = 0; i < rightCenters.length; i++) {
      final yTop = leftCenters[i * 2];
      final yBot = leftCenters[i * 2 + 1];
      final yOut = rightCenters[i];

      final topPath = Path()
        ..moveTo(0, yTop)
        ..cubicTo(midX, yTop, midX, yOut, size.width, yOut);

      final botPath = Path()
        ..moveTo(0, yBot)
        ..cubicTo(midX, yBot, midX, yOut, size.width, yOut);

      canvas.drawPath(topPath, activeTop[i] ? activePaint : basePaint);
      canvas.drawPath(botPath, activeBottom[i] ? activePaint : basePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _BracketConnectorPainter oldDelegate) {
    return true;
  }
}

class _BracketTieCard extends StatelessWidget {
  final KnockoutTieData tie;
  final bool isAdmin;
  final VoidCallback? onTap;

  const _BracketTieCard({
    required this.tie,
    required this.isAdmin,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final winner = tie.winner;
    final isWinA = winner != null && tie.teamA?.id == winner.id;
    final isWinB = winner != null && tie.teamB?.id == winner.id;
    final showScores = tie.status != 'scheduled';

    Color statusColor;
    String statusText;
    if (tie.status == 'live') {
      statusColor = Colors.redAccent;
      statusText = 'LIVE';
    } else if (tie.status == 'finished') {
      statusColor = colors.primary;
      statusText = 'FT';
    } else {
      statusColor = colors.onSurfaceVariant;
      statusText = _formatShortDateTime(tie.leg1At);
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colors.surfaceContainerHigh.withValues(alpha: 0.94),
              colors.surfaceContainerLow.withValues(alpha: 0.9),
            ],
          ),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: tie.status == 'live'
                ? Colors.redAccent
                : (winner != null ? colors.primary : colors.outlineVariant),
            width: winner != null ? 1.5 : 1.0,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1.5,
                  ),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    tie.label,
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w900,
                      color: colors.primary,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      statusText,
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                    if (isAdmin) ...[
                      const SizedBox(width: 4),
                      Icon(
                        Icons.edit_outlined,
                        size: 11,
                        color: colors.onSurfaceVariant,
                      ),
                    ],
                  ],
                ),
              ],
            ),
            _buildTeamRow(
              context,
              team: tie.teamA,
              placeholder: tie.placeholderA,
              leg1: tie.leg1A,
              leg2: tie.leg2A,
              agg: tie.aggA,
              isWinner: isWinA,
              showScores: showScores,
              penTag: tie.penWinner == 'A',
            ),
            _buildTeamRow(
              context,
              team: tie.teamB,
              placeholder: tie.placeholderB,
              leg1: tie.leg1B,
              leg2: tie.leg2B,
              agg: tie.aggB,
              isWinner: isWinB,
              showScores: showScores,
              penTag: tie.penWinner == 'B',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamRow(
    BuildContext context, {
    required TeamModel? team,
    required String placeholder,
    required int leg1,
    required int leg2,
    required int agg,
    required bool isWinner,
    required bool showScores,
    required bool penTag,
  }) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        if (team != null)
          _TeamLogo(team: team, size: 18)
        else
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.surfaceContainerHighest,
              border: Border.all(color: colors.outlineVariant),
            ),
            child: const Icon(Icons.shield_outlined, size: 11),
          ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            team?.name ?? placeholder,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isWinner ? FontWeight.w900 : FontWeight.w600,
              color: team == null
                  ? colors.onSurfaceVariant
                  : (isWinner ? colors.primary : null),
            ),
          ),
        ),
        if (showScores) ...[
          if (!tie.isSingleLeg)
            Text(
              '($leg1,$leg2) ',
              style: TextStyle(
                fontSize: 10,
                color: colors.onSurfaceVariant,
              ),
            ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
            decoration: BoxDecoration(
              color: isWinner
                  ? colors.primary.withValues(alpha: 0.2)
                  : colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              penTag ? '$agg (P)' : '$agg',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w900,
                color: isWinner ? colors.primary : null,
              ),
            ),
          ),
        ] else
          Text(
            '-',
            style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
          ),
      ],
    );
  }
}