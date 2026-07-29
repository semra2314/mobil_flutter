import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/proverb_service.dart';
import '../services/theme_service.dart';
import '../services/auth_service.dart';
import 'proverb_detail_screen.dart';
import 'themes_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: const [
          ExploreScreen(),
          DailyProverbScreen(),
          FavoritesScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Keşfet',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.today),
            label: 'Günün Sözü',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoriler',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keşfet'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: ProverbSearchDelegate(),
              );
            },
          ),
        ],
      ),
      body: Consumer<ThemeService>(
        builder: (context, themeService, _) {
          final themes = themeService.themes;
          
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: themes.length,
            itemBuilder: (context, index) {
              final theme = themes[index];
              return ThemeCard(theme: theme);
            },
          );
        },
      ),
    );
  }
}

class ThemeCard extends StatelessWidget {
  final AppTheme theme;

  const ThemeCard({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ThemesScreen(selectedTheme: theme),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                color: Color(
                  int.parse(theme.colors.background.replaceFirst('#', '0xFF')),
                ),
                child: Center(
                  child: Text(
                    'Ataların Sözü',
                    style: TextStyle(
                      color: Color(
                        int.parse(theme.colors.text.replaceFirst('#', '0xFF')),
                      ),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    theme.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  if (theme.isPremium)
                    const Row(
                      children: [
                        Icon(Icons.star, size: 12, color: Colors.amber),
                        SizedBox(width: 4),
                        Text(
                          'Premium',
                          style: TextStyle(fontSize: 12, color: Colors.amber),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DailyProverbScreen extends StatelessWidget {
  const DailyProverbScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Günün Sözü'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ProverbService>().refreshDailyProverb();
            },
          ),
        ],
      ),
      body: Consumer<ProverbService>(
        builder: (context, proverbService, _) {
          final proverb = proverbService.dailyProverb;

          if (proverb == null) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            proverb.type,
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          proverb.title,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 16),
                        const Divider(),
                        const SizedBox(height: 16),
                        Text(
                          'Anlamı:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          proverb.meaning,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Örnek:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          proverb.exampleSentence,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontStyle: FontStyle.italic,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProverbDetailScreen(proverb: proverb),
                      ),
                    );
                  },
                  icon: const Icon(Icons.info_outline),
                  label: const Text('Detayları Gör'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = context.watch<AuthService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 16),
            Text(
              authService.user?.email ?? 'Giriş yapılmadı',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              authService.isAuthenticated ? 'Premium Üye' : 'Standart Üye',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            if (!authService.isAuthenticated)
              ElevatedButton(
                onPressed: () => _showSignInDialog(context),
                child: const Text('Giriş Yap'),
              ),
            if (authService.isAuthenticated)
              ElevatedButton(
                onPressed: () => authService.signOut(),
                child: const Text('Çıkış Yap'),
              ),
          ],
        ),
      ),
    );
  }

  void _showSignInDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Giriş Yap'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('E-posta ile Giriş'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement email sign in
              },
            ),
            ListTile(
              leading: const Icon(Icons.g_mobiledata),
              title: const Text('Google ile Giriş'),
              onTap: () {
                Navigator.pop(context);
                context.read<AuthService>().signInWithGoogle();
              },
            ),
            ListTile(
              leading: const Icon(Icons.apple),
              title: const Text('Apple ile Giriş'),
              onTap: () {
                Navigator.pop(context);
                context.read<AuthService>().signInWithApple();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ProverbSearchDelegate extends SearchDelegate<String> {
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Consumer<ProverbService>(
      builder: (context, proverbService, _) {
        proverbService.searchProverbs(query);
        final results = proverbService.searchResults;

        if (results.isEmpty) {
          return const Center(
            child: Text('Sonuç bulunamadı'),
          );
        }

        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) {
            final proverb = results[index];
            return ListTile(
              title: Text(proverb.title),
              subtitle: Text(proverb.meaning),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProverbDetailScreen(proverb: proverb),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Consumer<ProverbService>(
      builder: (context, proverbService, _) {
        if (query.isEmpty) {
          return const Center(
            child: Text('Atasözü veya deyim arayın'),
          );
        }

        proverbService.searchProverbs(query);
        final results = proverbService.searchResults;

        if (results.isEmpty) {
          return const Center(
            child: Text('Sonuç bulunamadı'),
          );
        }

        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) {
            final proverb = results[index];
            return ListTile(
              title: Text(proverb.title),
              subtitle: Text(proverb.meaning),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProverbDetailScreen(proverb: proverb),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}