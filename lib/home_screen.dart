import 'package:flutter/material.dart';

import 'data/sample_data.dart';
import 'models.dart';
import 'theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onMatchTap});

  final ValueChanged<FixtureMatch> onMatchTap;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          snap: true,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          surfaceTintColor: Colors.transparent,
          title: const Text(
            'GoalPulse',
            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.4),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_rounded),
            ),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate(
              [
                const _HeroBanner(),
                const SizedBox(height: 20),
                _SectionHeader(
                  title: 'Sedang Live',
                  subtitle: 'Pantau momentum laga dan status realtime',
                  action: 'Lihat semua',
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                ...liveMatches.map(
                  (match) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: MatchCard(
                      match: match,
                      onTap: () => onMatchTap(match),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _SectionHeader(
                  title: 'Liga Populer',
                  subtitle: 'Akses cepat ke kompetisi teratas',
                  action: 'Jelajahi',
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 116,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: favoriteLeagues.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final league = favoriteLeagues[index];
                      return _LeagueCard(league: league);
                    },
                  ),
                ),
                const SizedBox(height: 20),
                _SectionHeader(
                  title: 'Pertandingan Mendatang',
                  subtitle: 'Kickoff segera di berbagai liga besar',
                  action: 'Jadwal',
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                ...upcomingMatches.map(
                  (match) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: MatchCard(
                      match: match,
                      compact: true,
                      onTap: () => onMatchTap(match),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1B2A4A),
            Color(0xFF0F172A),
            Color(0xFF183B2F),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.24),
            blurRadius: 22,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.neonGreen.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'PULSE LIVE MATCH',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: AppTheme.neonGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Pantau setiap gol, kartu, dan perubahan momentum di satu tempat.',
                  style: TextStyle(
                    fontSize: 22,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'UI olahraga modern bernuansa gelap dengan jadwal, klasemen, favorit, dan prediksi.',
                  style: TextStyle(color: AppTheme.softText, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [Color(0xFF22C55E), Color(0xFF0F172A)],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.neonGreen.withOpacity(0.26),
                  blurRadius: 18,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(Icons.sports_soccer, size: 42),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.action,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: AppTheme.softText)),
            ],
          ),
        ),
        TextButton(onPressed: onTap, child: Text(action)),
      ],
    );
  }
}

class _LeagueCard extends StatelessWidget {
  const _LeagueCard({required this.league});

  final League league;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            league.accent.withOpacity(0.22),
            Theme.of(context).colorScheme.surface,
          ],
        ),
        border: Border.all(color: league.accent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 19,
            backgroundColor: league.accent,
            child: Text(
              league.badge,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
            ),
          ),
          const Spacer(),
          Text(
            league.name,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Text(
            league.country,
            style: const TextStyle(color: AppTheme.softText, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.match,
    required this.onTap,
    this.compact = false,
  });

  final FixtureMatch match;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: Theme.of(context).colorScheme.surface,
            border: Border.all(
              color: match.status == MatchStatus.live
                  ? AppTheme.neonGreen.withOpacity(0.28)
                  : Colors.white.withOpacity(0.08),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.22),
                blurRadius: 20,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  _StatusPill(match: match),
                  const Spacer(),
                  Text(
                    match.kickoff,
                    style: const TextStyle(color: AppTheme.softText, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(child: _TeamSide(team: match.homeTeam, alignEnd: false)),
                  Column(
                    children: [
                      Text(
                        '${match.homeScore} - ${match.awayScore}',
                        style: TextStyle(
                          fontSize: compact ? 28 : 32,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.8,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        match.status == MatchStatus.live ? match.minute : 'VS',
                        style: const TextStyle(
                          color: AppTheme.softText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Expanded(child: _TeamSide(team: match.awayTeam, alignEnd: true)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      match.league.name,
                      style: const TextStyle(
                        color: AppTheme.softText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(Icons.arrow_forward_rounded, size: 18, color: AppTheme.softText),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.match});

  final FixtureMatch match;

  @override
  Widget build(BuildContext context) {
    final isLive = match.status == MatchStatus.live;
    final color = isLive ? AppTheme.neonGreen : AppTheme.electricBlue;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLive)
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.14),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            match.statusLabel,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ],
    );
  }
}

class _TeamSide extends StatelessWidget {
  const _TeamSide({required this.team, required this.alignEnd});

  final Team team;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: team.color.withOpacity(0.2),
          child: Text(
            team.logo,
            style: TextStyle(
              color: team.color,
              fontWeight: FontWeight.w900,
              fontSize: 16,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          team.shortName,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          team.name,
          textAlign: alignEnd ? TextAlign.right : TextAlign.left,
          style: const TextStyle(color: AppTheme.softText, fontSize: 11),
        ),
      ],
    );
  }
}
