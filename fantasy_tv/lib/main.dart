import 'package:flutter/material.dart';

import 'services/app_services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final services = await AppServices.initialize();
  runApp(FantasyRealityTvApp(services: services));
}

class FantasyRealityTvApp extends StatelessWidget {
  const FantasyRealityTvApp({super.key, required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fantasy Reality TV',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(services: services),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    final supabaseConnected = services.supabase != null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Fantasy Reality TV'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Database setup',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            _StatusRow(
              label: 'Local SQLite',
              ready: true,
              detail: 'fantasy_reality_tv.sqlite',
            ),
            const SizedBox(height: 12),
            _StatusRow(
              label: 'Supabase',
              ready: supabaseConnected,
              detail: supabaseConnected
                  ? services.config.supabaseUrl
                  : 'Add SUPABASE_URL and SUPABASE_ANON_KEY to .env',
            ),
            const SizedBox(height: 24),
            Text(
              supabaseConnected
                  ? 'Remote and local databases are ready.'
                  : 'Local SQLite is ready. Configure Supabase in .env to connect to Postgres.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({
    required this.label,
    required this.ready,
    required this.detail,
  });

  final String label;
  final bool ready;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          ready ? Icons.check_circle : Icons.info_outline,
          color: ready ? Colors.green : Colors.orange,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.titleMedium),
              Text(detail, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
