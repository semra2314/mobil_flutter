import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/theme.dart';
import '../services/theme_service.dart';
import '../services/proverb_service.dart';

class ThemesScreen extends StatelessWidget {
  final AppTheme selectedTheme;

  const ThemesScreen({super.key, required this.selectedTheme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedTheme.name),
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
                // Phone mockup preview
                Container(
                  height: 400,
              decoration: BoxDecoration(
                color: Color(
                  int.parse(selectedTheme.colors.background.replaceFirst('#', '0xFF')),
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Color(
                          int.parse(selectedTheme.colors.accent.replaceFirst('#', '0xFF')),
                        ).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        proverb.type,
                        style: TextStyle(
                          color: Color(
                            int.parse(selectedTheme.colors.text.replaceFirst('#', '0xFF')),
                          ),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      proverb.title,
                      style: TextStyle(
                        color: Color(
                          int.parse(selectedTheme.colors.text.replaceFirst('#', '0xFF')),
                        ),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
                const SizedBox(height: 32),
                // Theme details
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tema Özellikleri',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        _buildColorRow('Arka Plan', selectedTheme.colors.background),
                        _buildColorRow('Metin', selectedTheme.colors.text),
                        _buildColorRow('Vurgu', selectedTheme.colors.accent),
                        const SizedBox(height: 16),
                        Text('Font: ${selectedTheme.fontFamily}'),
                        Text('Layout: ${selectedTheme.layoutStyle}'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Premium badge
                if (selectedTheme.isPremium)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Premium Tema',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.amber,
                                ),
                              ),
                              Text(
                                'Bu temayı kullanmak için premium üyelik gereklidir',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 24),
                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          context.read<ThemeService>().selectTheme(selectedTheme);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${selectedTheme.name} seçildi')),
                          );
                        },
                        icon: const Icon(Icons.check),
                        label: const Text('Temayı Seç'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Implement widget installation guide
                          _showWidgetGuide(context);
                        },
                        icon: const Icon(Icons.widgets),
                        label: const Text('Widget Ekle'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildColorRow(String label, String colorHex) {
    return Row(
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Color(int.parse(colorHex.replaceFirst('#', '0xFF'))),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text('$label: $colorHex'),
      ],
    );
  }

  void _showWidgetGuide(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Widget Nasıl Eklenir?'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'iOS:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text('1. Ana ekranda uzun basın\n2. Sol üstteki (+) butonuna tıklayın\n3. "Ataların Sözü" widget\'ını bulun\n4. İstediğiniz boyutu seçin\n5. Temayı yapılandırın'),
              const SizedBox(height: 16),
              const Text(
                'Android:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text('1. Ana ekranda boş alana uzun basın\n2. "Widget" seçeneğini seçin\n3. "Ataların Sözü" widget\'ını bulun\n4. İstediğiniz boyutu seçin\n5. Temayı yapılandırın'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Anladım'),
          ),
        ],
      ),
    );
  }
}