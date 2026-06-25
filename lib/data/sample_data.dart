import 'package:flutter/material.dart';

import '../models.dart';
import '../theme/app_theme.dart';

const leaguePremier = League(
  name: 'Premier League',
  country: 'England',
  badge: 'PL',
  accent: Color(0xFF22C55E),
);

const leagueUcl = League(
  name: 'Champions League',
  country: 'Europe',
  badge: 'UCL',
  accent: Color(0xFF3B82F6),
);

const leagueSerieA = League(
  name: 'Serie A',
  country: 'Italy',
  badge: 'SA',
  accent: Color(0xFFF97316),
);

const arsenal = Team(
  name: 'Arsenal',
  shortName: 'ARS',
  logo: 'A',
  color: Color(0xFFE11D48),
  stadium: 'Emirates Stadium',
  coach: 'Mikel Arteta',
);

const manCity = Team(
  name: 'Manchester City',
  shortName: 'MCI',
  logo: 'C',
  color: Color(0xFF60A5FA),
  stadium: 'Etihad Stadium',
  coach: 'Pep Guardiola',
);

const interMilan = Team(
  name: 'Inter Milan',
  shortName: 'INT',
  logo: 'I',
  color: Color(0xFF38BDF8),
  stadium: 'San Siro',
  coach: 'Simone Inzaghi',
);

const acMilan = Team(
  name: 'AC Milan',
  shortName: 'MIL',
  logo: 'M',
  color: Color(0xFFEF4444),
  stadium: 'San Siro',
  coach: 'Stefano Pioli',
);

const realMadrid = Team(
  name: 'Real Madrid',
  shortName: 'RMA',
  logo: 'R',
  color: Color(0xFFFACC15),
  stadium: 'Santiago Bernabeu',
  coach: 'Carlo Ancelotti',
);

const bayern = Team(
  name: 'Bayern Munchen',
  shortName: 'FCB',
  logo: 'B',
  color: Color(0xFFDC2626),
  stadium: 'Allianz Arena',
  coach: 'Thomas Tuchel',
);

final liveMatches = <FixtureMatch>[
  FixtureMatch(
    league: leaguePremier,
    homeTeam: arsenal,
    awayTeam: manCity,
    status: MatchStatus.live,
    minute: "78'",
    homeScore: 2,
    awayScore: 1,
    kickoff: 'Hari ini, 20:00 WIB',
    venue: 'Emirates Stadium',
    prediction: 'Arsenal 2 - 1 Manchester City',
    stats: const [
      MatchStat(label: 'Penguasaan bola', homeValue: 54, awayValue: 46),
      MatchStat(label: 'Tembakan', homeValue: 12, awayValue: 8),
      MatchStat(label: 'Tembakan ke gawang', homeValue: 5, awayValue: 3),
      MatchStat(label: 'Tendangan sudut', homeValue: 7, awayValue: 4),
      MatchStat(label: 'Pelanggaran', homeValue: 10, awayValue: 12),
    ],
    events: const [
      MatchEvent(
        minute: "14'",
        title: 'Gol',
        subtitle: 'Saka melengkungkan bola ke pojok atas',
        icon: Icons.sports_soccer,
        color: AppTheme.neonGreen,
      ),
      MatchEvent(
        minute: "39'",
        title: 'Kartu kuning',
        subtitle: 'Ruben Dias mendapat kartu karena pelanggaran taktis',
        icon: Icons.stop_circle,
        color: AppTheme.scoreOrange,
      ),
      MatchEvent(
        minute: "61'",
        title: 'Gol',
        subtitle: 'Haaland menyamakan kedudukan lewat serangan balik',
        icon: Icons.sports_soccer,
        color: AppTheme.electricBlue,
      ),
      MatchEvent(
        minute: "73'",
        title: 'Gol',
        subtitle: 'Martinelli membawa kembali keunggulan',
        icon: Icons.sports_soccer,
        color: AppTheme.neonGreen,
      ),
    ],
    h2h: const [
      'Arsenal 2 - 2 Manchester City',
      'Manchester City 3 - 1 Arsenal',
      'Arsenal 1 - 0 Manchester City',
    ],
  ),
  FixtureMatch(
    league: leagueUcl,
    homeTeam: realMadrid,
    awayTeam: bayern,
    status: MatchStatus.live,
    minute: "55'",
    homeScore: 1,
    awayScore: 1,
    kickoff: 'Hari ini, 22:00 WIB',
    venue: 'Santiago Bernabeu',
    prediction: 'Real Madrid 2 - 1 Bayern',
    stats: const [
      MatchStat(label: 'Penguasaan bola', homeValue: 47, awayValue: 53),
      MatchStat(label: 'Tembakan', homeValue: 9, awayValue: 11),
      MatchStat(label: 'Tembakan ke gawang', homeValue: 4, awayValue: 4),
      MatchStat(label: 'Tendangan sudut', homeValue: 3, awayValue: 6),
      MatchStat(label: 'Pelanggaran', homeValue: 8, awayValue: 7),
    ],
    events: const [
      MatchEvent(
        minute: "18'",
        title: 'Gol',
        subtitle: 'Vinicius Jr. mencetak gol lewat serangan balik',
        icon: Icons.sports_soccer,
        color: AppTheme.neonGreen,
      ),
      MatchEvent(
        minute: "33'",
        title: 'Gol',
        subtitle: 'Kane menyamakan skor dari titik penalti',
        icon: Icons.sports_soccer,
        color: AppTheme.electricBlue,
      ),
    ],
    h2h: const [
      'Real Madrid 1 - 1 Bayern',
      'Bayern 0 - 4 Real Madrid',
      'Real Madrid 2 - 2 Bayern',
    ],
  ),
];

final upcomingMatches = <FixtureMatch>[
  FixtureMatch(
    league: leagueSerieA,
    homeTeam: interMilan,
    awayTeam: acMilan,
    status: MatchStatus.upcoming,
    minute: '--',
    homeScore: 0,
    awayScore: 0,
    kickoff: 'Besok, 01:00 WIB',
    venue: 'San Siro',
    prediction: 'Inter Milan 2 - 1 AC Milan',
    stats: const [
      MatchStat(label: 'Penguasaan bola', homeValue: 0, awayValue: 0),
      MatchStat(label: 'Tembakan', homeValue: 0, awayValue: 0),
      MatchStat(label: 'Tendangan sudut', homeValue: 0, awayValue: 0),
    ],
    events: const [],
    h2h: const [
      'Inter Milan 2 - 1 AC Milan',
      'AC Milan 1 - 1 Inter Milan',
      'Inter Milan 3 - 0 AC Milan',
    ],
  ),
  FixtureMatch(
    league: leaguePremier,
    homeTeam: arsenal,
    awayTeam: realMadrid,
    status: MatchStatus.upcoming,
    minute: '--',
    homeScore: 0,
    awayScore: 0,
    kickoff: 'Jumat, 02:45 WIB',
    venue: 'Venue netral',
    prediction: 'Arsenal 1 - 1 Real Madrid',
    stats: const [],
    events: const [],
    h2h: const [
      'Arsenal 0 - 1 Real Madrid',
      'Real Madrid 2 - 2 Arsenal',
      'Arsenal 1 - 1 Real Madrid',
    ],
  ),
];

final standings = <StandingEntry>[
  StandingEntry(position: 1, team: arsenal, played: 31, points: 74, goalDifference: 41),
  StandingEntry(position: 2, team: manCity, played: 31, points: 71, goalDifference: 37),
  StandingEntry(position: 3, team: realMadrid, played: 30, points: 68, goalDifference: 28),
  StandingEntry(position: 4, team: bayern, played: 30, points: 64, goalDifference: 24),
  StandingEntry(position: 5, team: interMilan, played: 31, points: 61, goalDifference: 19),
  StandingEntry(position: 6, team: acMilan, played: 31, points: 58, goalDifference: 12),
];

final topScorers = <TopScorer>[
  const TopScorer(name: 'Erling Haaland', team: manCity, goals: 28, photo: 'H'),
  const TopScorer(name: 'Bukayo Saka', team: arsenal, goals: 21, photo: 'S'),
  const TopScorer(name: 'Harry Kane', team: bayern, goals: 20, photo: 'K'),
];

final favoriteTeams = <Team>[arsenal, interMilan, realMadrid];
final favoriteLeagues = <League>[leaguePremier, leagueUcl, leagueSerieA];
