import 'package:flutter/material.dart';

enum MatchStatus { live, upcoming, finished }

class Team {
  const Team({
    required this.name,
    required this.shortName,
    required this.logo,
    required this.color,
    required this.stadium,
    required this.coach,
  });

  final String name;
  final String shortName;
  final String logo;
  final Color color;
  final String stadium;
  final String coach;
}

class League {
  const League({
    required this.name,
    required this.country,
    required this.badge,
    required this.accent,
  });

  final String name;
  final String country;
  final String badge;
  final Color accent;
}

class MatchStat {
  const MatchStat({
    required this.label,
    required this.homeValue,
    required this.awayValue,
  });

  final String label;
  final int homeValue;
  final int awayValue;
}

class MatchEvent {
  const MatchEvent({
    required this.minute,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String minute;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class StandingEntry {
  const StandingEntry({
    required this.position,
    required this.team,
    required this.played,
    required this.points,
    required this.goalDifference,
  });

  final int position;
  final Team team;
  final int played;
  final int points;
  final int goalDifference;
}

class TopScorer {
  const TopScorer({
    required this.name,
    required this.team,
    required this.goals,
    required this.photo,
  });

  final String name;
  final Team team;
  final int goals;
  final String photo;
}

class FixtureMatch {
  const FixtureMatch({
    required this.league,
    required this.homeTeam,
    required this.awayTeam,
    required this.status,
    required this.minute,
    required this.homeScore,
    required this.awayScore,
    required this.kickoff,
    required this.venue,
    required this.prediction,
    required this.stats,
    required this.events,
    required this.h2h,
  });

  final League league;
  final Team homeTeam;
  final Team awayTeam;
  final MatchStatus status;
  final String minute;
  final int homeScore;
  final int awayScore;
  final String kickoff;
  final String venue;
  final String prediction;
  final List<MatchStat> stats;
  final List<MatchEvent> events;
  final List<String> h2h;

  String get statusLabel {
    switch (status) {
      case MatchStatus.live:
        return 'LANGSUNG';
      case MatchStatus.finished:
        return 'SELESAI';
      case MatchStatus.upcoming:
        return 'AKAN DATANG';
    }
  }
}
