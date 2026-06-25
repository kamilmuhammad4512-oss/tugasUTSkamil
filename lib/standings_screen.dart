import 'package:flutter/material.dart';

import 'data/sample_data.dart';
import 'models.dart';

class StandingsScreen extends StatelessWidget {
  const StandingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          title: const Text('Klasemen', style: TextStyle(fontWeight: FontWeight.w800)),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          surfaceTintColor: Colors.transparent,
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate(
              [
                const _LeagueSummary(),
                const SizedBox(height: 18),
                const Text(
                  'Tabel Klasemen',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                ...standings.map((entry) => _StandingRow(entry: entry)),
                const SizedBox(height: 20),
                const Text(
                  'Top Skor',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                ...topScorers.map((scorer) => _TopScorerCard(scorer: scorer)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LeagueSummary extends StatelessWidget {
  const _LeagueSummary();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary.withValues(alpha: 0.24),
            Theme.of(context).colorScheme.surface,
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 24,
            child: Text('PL', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Premier League', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                SizedBox(height: 4),
                Text('Ringkasan musim dan pratinjau tabel live', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StandingRow extends StatelessWidget {
  const _StandingRow({required this.entry});

  final StandingEntry entry;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 26,
            child: Text(
              '${entry.position}',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          CircleAvatar(
            radius: 17,
            backgroundColor: entry.team.color.withValues(alpha: 0.2),
            child: Text(
              entry.team.logo,
              style: TextStyle(color: entry.team.color, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              entry.team.name,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          _InfoColumn(label: 'P', value: '${entry.played}'),
          const SizedBox(width: 14),
          _InfoColumn(label: 'GD', value: '${entry.goalDifference}'),
          const SizedBox(width: 14),
          _InfoColumn(label: 'PTS', value: '${entry.points}'),
        ],
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  const _InfoColumn({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
      ],
    );
  }
}

class _TopScorerCard extends StatelessWidget {
  const _TopScorerCard({required this.scorer});

  final TopScorer scorer;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: scorer.team.color.withValues(alpha: 0.2),
            child: Text(
              scorer.photo,
              style: TextStyle(color: scorer.team.color, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(scorer.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(scorer.team.name, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Text('${scorer.goals}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}
