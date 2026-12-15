import 'package:flutter/material.dart';

class TournamentsScreen extends StatefulWidget {
  const TournamentsScreen({super.key});

  @override
  State<TournamentsScreen> createState() =>
      _TournamentsScreenState();
}

class _TournamentsScreenState
    extends State<TournamentsScreen> {
  static const Color red = Color(0xFFE32636);
  static const Color gold = Color(0xFFFFC857);

  String selectedMode = 'ALL';

  final List<Map<String, String>> tournaments = [
    {
      'name': 'FREE FIRE SOLO CUP',
      'mode': 'SOLO',
      'entry': 'FREE ENTRY',
      'status': 'OPEN',
    },
    {
      'name': 'PHOENIX DUO CLASH',
      'mode': 'DUO',
      'entry': 'FREE ENTRY',
      'status': 'OPEN',
    },
    {
      'name': 'SQUAD CHAMPIONSHIP',
      'mode': 'SQUAD',
      'entry': 'FREE ENTRY',
      'status': 'OPEN',
    },
    {
      'name': 'PHOENIX PRO CUP',
      'mode': 'SOLO',
      'entry': 'PAID ENTRY',
      'status': 'COMING SOON',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = tournaments.where((tournament) {
      return selectedMode == 'ALL' ||
          tournament['mode'] == selectedMode;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF090909),
        foregroundColor: Colors.white,
        title: const Text(
          'TOURNAMENTS',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'CHOOSE YOUR BATTLE',
            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Find your next tournament and rise to glory.',
            style: TextStyle(color: Colors.white54),
          ),
          const SizedBox(height: 25),

          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: ['ALL', 'SOLO', 'DUO', 'SQUAD']
                .map((mode) {
              final active = selectedMode == mode;

              return ChoiceChip(
                label: Text(mode),
                selected: active,
                selectedColor: red,
                backgroundColor: const Color(0xFF191919),
                labelStyle: TextStyle(
                  color: active ? Colors.white : gold,
                  fontWeight: FontWeight.bold,
                ),
                side: BorderSide(
                  color: active ? red : gold.withOpacity(0.4),
                ),
                onSelected: (_) {
                  setState(() {
                    selectedMode = mode;
                  });
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 25),

          ...filtered.map((tournament) {
            final isPaid =
                tournament['entry'] == 'PAID ENTRY';

            return Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: const Color(0xFF191919),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: red.withOpacity(0.45),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.emoji_events,
                        color: gold,
                        size: 30,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          tournament['name']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text(
                    '${tournament['mode']}  •  ${tournament['entry']}',
                    style: const TextStyle(
                      color: gold,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isPaid
                            ? Colors.white12
                            : gold,
                        foregroundColor:
                            isPaid ? Colors.white54 : Colors.black,
                      ),
                      onPressed: isPaid
                          ? null
                          : () {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Tournament joining will be available soon!',
                                  ),
                                ),
                              );
                            },
                      child: Text(
                        isPaid
                            ? 'PAID ENTRY UNAVAILABLE'
                            : 'VIEW TOURNAMENT',
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),

          if (filtered.isEmpty)
            const Center(
              child: Text(
                'No tournaments found.',
                style: TextStyle(color: Colors.white54),
              ),
            ),
        ],
      ),
    );
  }
}
