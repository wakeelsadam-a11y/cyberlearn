import 'package:flutter/material.dart';
import '../data/tools_data.dart';
import '../models/tool.dart';
import '../services/favorites_service.dart';
import '../services/theme_service.dart';
import 'quiz_screen.dart';
import 'tool_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  String? _selectedCategory;
  Set<String> _favorites = {};
  bool _onlyFavorites = false;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favs = await FavoritesService.load();
    if (mounted) setState(() => _favorites = favs);
  }

  Future<void> _toggleFavorite(String name) async {
    final favs = await FavoritesService.toggle(name);
    if (mounted) setState(() => _favorites = favs);
  }

  List<String> get _categories =>
      tools.map((t) => t.category).toSet().toList();

  List<Tool> get _filteredTools {
    return tools.where((t) {
      final matchesQuery = _query.isEmpty ||
          t.name.toLowerCase().contains(_query.toLowerCase()) ||
          t.arabicName.contains(_query) ||
          t.description.contains(_query) ||
          t.category.contains(_query);
      final matchesCategory =
          _selectedCategory == null || t.category == _selectedCategory;
      final matchesFav = !_onlyFavorites || _favorites.contains(t.name);
      return matchesQuery && matchesCategory && matchesFav;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filtered = _filteredTools;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CyberLearn'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'اختبار سريع',
            icon: const Icon(Icons.quiz),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizScreen()),
              );
            },
          ),
          IconButton(
            tooltip: isDark ? 'الوضع النهاري' : 'الوضع الليلي',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () async {
              final next = !isDark;
              themeNotifier.value = next ? ThemeMode.dark : ThemeMode.light;
              await ThemeService.setDark(next);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.amber.shade100,
            child: const Text(
              '⚠️ تطبيق تعليمي فقط - استخدم الأدوات في بيئات مصرح بها',
              style: TextStyle(fontSize: 12, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'ابحث عن أداة أو فئة...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: ChoiceChip(
                    label: const Text('⭐ المفضلة'),
                    selected: _onlyFavorites,
                    onSelected: (v) => setState(() => _onlyFavorites = v),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: ChoiceChip(
                    label: const Text('الكل'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ..._categories.map(
                  (cat) => Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: _selectedCategory == cat,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = cat),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'لا توجد نتائج مطابقة',
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final tool = filtered[index];
                      final isFav = _favorites.contains(tool.name);
                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ToolDetailScreen(
                                  tool: tool,
                                  isFavorite: isFav,
                                  onToggleFavorite: () =>
                                      _toggleFavorite(tool.name),
                                ),
                              ),
                            );
                            _loadFavorites();
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 12,
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 29,
                                  backgroundColor: Colors.indigo,
                                  child: Text(
                                    tool.name[0].toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 18),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(tool.name, style: const TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                      )),
                                      const SizedBox(height: 5),
                                      Text(tool.arabicName, style: TextStyle(
                                        fontSize: 15,
                                        color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(.72),
                                      )),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: isFav ? 'إزالة من المفضلة' : 'إضافة للمفضلة',
                                  icon: Icon(
                                    isFav ? Icons.star : Icons.star_border,
                                    color: isFav ? Colors.amber.shade700 : Colors.grey,
                                  ),
                                  onPressed: () => _toggleFavorite(tool.name),
                                ),
                                const Icon(Icons.chevron_right, size: 28),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const QuizScreen()),
          );
        },
        icon: const Icon(Icons.school),
        label: const Text('اختبر نفسك'),
      ),
    );
  }
}
