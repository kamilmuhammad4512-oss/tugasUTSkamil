import 'package:flutter/material.dart';

import 'models.dart';
import 'theme/app_theme.dart';

class MatchDetailScreen extends StatefulWidget {
  const MatchDetailScreen({super.key, required this.match});

  final FixtureMatch match;

  @override
  State<MatchDetailScreen> createState() => _MatchDetailScreenState();
}

class _MatchDetailScreenState extends State<MatchDetailScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final match = widget.match;

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            pinned: true,
            expandedHeight: 280,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: _Header(match: match),
            ),
            bottom: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Statistik'),
                Tab(text: 'Timeline'),
                Tab(text: 'Susunan'),
                Tab(text: 'H2H'),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _StatsTab(match: match),
            _TimelineTab(match: match),
            _LineupTab(match: match),
            _H2HTab(match: match),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.match});

  final FixtureMatch match;

  @override
  Widget build(BuildContext context) {
    final isLive = match.status == MatchStatus.live;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B1220), Color(0xFF10243C), Color(0xFF0B1220)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isLive
                          ? AppTheme.neonGreen.withOpacity(0.16)
                          : AppTheme.electricBlue.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      match.statusLabel,
                      style: TextStyle(
                        color: isLive ? AppTheme.neonGreen : AppTheme.electricBlue,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Center(
                child: Column(
                  children: [
                    Text(
                      match.league.name,
                      style: const TextStyle(color: AppTheme.softText),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: _TeamColumn(team: match.homeTeam, alignEnd: false),
                        ),
                        Column(
                          children: [
                            Text(
                              '${match.homeScore} - ${match.awayScore}',
                              style: const TextStyle(
                                fontSize: 38,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -1.2,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isLive ? match.minute : match.kickoff,
                              style: const TextStyle(
                                color: AppTheme.softText,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: _TeamColumn(team: match.awayTeam, alignEnd: true),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TeamColumn extends StatelessWidget {
  const _TeamColumn({required this.team, required this.alignEnd});

  final Team team;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: team.color.withOpacity(0.2),
          child: Text(team.logo, style: TextStyle(color: team.color, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(height: 10),
        Text(team.name, textAlign: alignEnd ? TextAlign.right : TextAlign.left),
        const SizedBox(height: 4),
        Text(team.stadium, style: const TextStyle(color: AppTheme.softText, fontSize: 12)),
      ],
    );
  }
}

class _StatsTab extends StatelessWidget {
  const _StatsTab({required this.match});

  final FixtureMatch match;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Statistik Pertandingan'),
        const SizedBox(height: 12),
        ...match.stats.map((stat) => _StatRow(stat: stat, home: match.homeTeam, away: match.awayTeam)),
        const SizedBox(height: 18),
        _PredictionCard(match: match),
        const SizedBox(height: 18),
        _InfoCard(
          title: 'Stadion',
          value: match.venue,
          subtitle: '${match.homeTeam.coach} vs ${match.awayTeam.coach}',
        ),
      ],
    );
  }
}

class _TimelineTab extends StatelessWidget {
  const _TimelineTab({required this.match});

  final FixtureMatch match;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Timeline Kejadian'),
        const SizedBox(height: 12),
        if (match.events.isEmpty)
          _InfoCard(
            title: 'Belum ada kejadian',
            value: 'Timeline akan terisi setelah pertandingan dimulai.',
            subtitle: match.kickoff,
          )
        else
          ...match.events.map((event) => _EventTile(event: event)),
      ],
    );
  }
}

class _LineupTab extends StatelessWidget {
  const _LineupTab({required this.match});

  final FixtureMatch match;

  @override
  Widget build(BuildContext context) {
    const homePlayers = ['Kiper', 'Bek sayap', 'Gelandang', 'Winger', 'Striker'];
    const awayPlayers = ['Penjaga gawang', 'Bek tengah', 'Playmaker', 'Penyerang sayap', 'Nomor 9'];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Susunan Awal'),
        const SizedBox(height: 12),
        _LineupCard(
          title: match.homeTeam.name,
          players: homePlayers,
          color: match.homeTeam.color,
        ),
        const SizedBox(height: 12),
        _LineupCard(
          title: match.awayTeam.name,
          players: awayPlayers,
          color: match.awayTeam.color,
        ),
      ],
    );
  }
}

class _H2HTab extends StatelessWidget {
  const _H2HTab({required this.match});

  final FixtureMatch match;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Rekam Pertemuan'),
        const SizedBox(height: 12),
        ...match.h2h.map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(item, style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800));
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.stat,
    required this.home,
    required this.away,
  });

  final MatchStat stat;
  final Team home;
  final Team away;

  @override
  Widget build(BuildContext context) {
    final total = (stat.homeValue + stat.awayValue).clamp(1, 999);
    final homeWidth = stat.homeValue / total;
    final awayWidth = stat.awayValue / total;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${stat.homeValue}%', style: TextStyle(color: home.color, fontWeight: FontWeight.w800)),
              Text(stat.label, style: const TextStyle(fontWeight: FontWeight.w700)),
              Text('${stat.awayValue}%', style: TextStyle(color: away.color, fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 10,
              child: Row(
                children: [
                  Expanded(
                    flex: (homeWidth * 100).round().clamp(1, 100),
                    child: Container(color: home.color),
                  ),
                  Expanded(
                    flex: (awayWidth * 100).round().clamp(1, 100),
                    child: Container(color: away.color),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PredictionCard extends StatelessWidget {
  const _PredictionCard({required this.match});

  final FixtureMatch match;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          colors: [
            AppTheme.neonGreen.withOpacity(0.18),
            Theme.of(context).colorScheme.surface,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Prediksi Pertandingan AI', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(match.prediction, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text(
            'Probabilitas menang dan perkiraan skor bisa diganti output model live nanti.',
            style: TextStyle(color: AppTheme.softText, height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  final String title;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: AppTheme.softText)),
        ],
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});

  final MatchEvent event;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: event.color.withOpacity(0.16),
              shape: BoxShape.circle,
            ),
            child: Icon(event.icon, color: event.color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(event.subtitle, style: const TextStyle(color: AppTheme.softText)),
              ],
            ),
          ),
          Text(event.minute, style: const TextStyle(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _LineupCard extends StatelessWidget {
  const _LineupCard({
    required this.title,
    required this.players,
    required this.color,
  });

  final String title;
  final List<String> players;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withOpacity(0.16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: color.withOpacity(0.18),
                child: Text(title[0], style: TextStyle(color: color, fontWeight: FontWeight.w900)),
              ),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: players
                .map(
                  (player) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(player, style: TextStyle(color: color, fontWeight: FontWeight.w700)),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
