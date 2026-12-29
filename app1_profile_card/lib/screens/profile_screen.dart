import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/glow_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  Widget contact(IconData icon, String label, String value, Color color) {
    return GlowCard(
      color: color,
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(label),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student ID'),
        actions: [
          Icon(isDark ? Icons.dark_mode : Icons.light_mode),
          Switch(value: isDark, onChanged: onThemeChanged),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: Neon.gradient,
                    ),
                    child: const CircleAvatar(
                      radius: 60,
                      child: Text('PF', style: TextStyle(fontSize: 36)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Princewill Promise Folorunsho',
                    textAlign: TextAlign.center,
                    style: text.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text('25/10MSC143'),
                  const Text('Computer Science, 300 Level'),
                  const SizedBox(height: 20),
                  const GlowCard(
                    color: Neon.purple,
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'Computer Science student who enjoys building apps.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  contact(
                    Icons.email,
                    'Email',
                    'youngprince11232007@gmail.com',
                    Neon.cyan,
                  ),
                  contact(
                    Icons.phone,
                    'Phone',
                    '08136999920',
                    Neon.pink,
                  ),
                  contact(
                    Icons.code,
                    'GitHub',
                    '@Princewill1123',
                    Neon.orange,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}