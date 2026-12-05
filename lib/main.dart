

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const JPSSchoolFinanceApp());
}

class JPSSchoolFinanceApp extends StatefulWidget {
  const JPSSchoolFinanceApp({super.key});

  @override
  State<JPSSchoolFinanceApp> createState() =>
      _JPSSchoolFinanceAppState();
}

class _JPSSchoolFinanceAppState
    extends State<JPSSchoolFinanceApp> {
  ThemeMode themeMode = ThemeMode.light;
  Locale locale = const Locale('fr');

  void changeTheme() {
    setState(() {
      themeMode = themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  void changeLanguage(String language) {
    setState(() {
      locale = Locale(language);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JPS SCHOOL FINANCE',
      locale: locale,
      supportedLocales: const [
        Locale('fr'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF123C68),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF123C68),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: HomePage(
        onThemeChange: changeTheme,
        onLanguageChange: changeLanguage,
        locale: locale,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback onThemeChange;
  final Function(String) onLanguageChange;
  final Locale locale;

  const HomePage({
    super.key,
    required this.onThemeChange,
    required this.onLanguageChange,
    required this.locale,
  });

  @override
  Widget build(BuildContext context) {
    final isFrench = locale.languageCode == 'fr';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'JPS SCHOOL FINANCE',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: onThemeChange,
            icon: const Icon(Icons.dark_mode_outlined),
          ),
          PopupMenuButton<String>(
            initialValue: locale.languageCode,
            onSelected: onLanguageChange,
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'fr', child: Text('Français')),
              PopupMenuItem(value: 'en', child: Text('English')),
            ],
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Icon(Icons.language),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            isFrench
                ? 'Gestion financière scolaire'
                : 'School financial management',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            isFrench
                ? 'Bienvenue dans votre espace de gestion.'
                : 'Welcome to your management dashboard.',
          ),
          const SizedBox(height: 24),
          GridView.count(
            crossAxisCount:
                MediaQuery.of(context).size.width > 650 ? 3 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.3,
            children: [
              _dashboardCard(
                context,
                Icons.account_balance,
                isFrench ? 'Établissements' : 'Schools',
              ),
              _dashboardCard(
                context,
                Icons.school,
                isFrench ? 'Élèves' : 'Students',
              ),
              _dashboardCard(
                context,
                Icons.class_,
                isFrench ? 'Classes' : 'Classes',
              ),
              _dashboardCard(
                context,
                Icons.receipt_long,
                isFrench ? 'Frais scolaires' : 'School fees',
              ),
              _dashboardCard(
                context,
                Icons.payments,
                isFrench ? 'Paiements' : 'Payments',
              ),
              _dashboardCard(
                context,
                Icons.analytics,
                isFrench ? 'Rapports' : 'Reports',
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Ir Jean-Paul Lugozi',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _dashboardCard(
    BuildContext context,
    IconData icon,
    String label,
  ) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
