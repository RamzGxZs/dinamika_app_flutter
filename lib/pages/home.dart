import 'package:flutter/material.dart';
import 'package:dinamika_app_flutter/widgets/modern_app_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _showSearch = false;
  final _searchCtrl = TextEditingController();
  final _searchFocus = FocusNode();
  final List<String> _dummyData = const [
    'Home page',
    'Transaction page',
    'Recaps page',
    'Settings page',
  ];

  @override
  void initState() {
    super.initState();
    _searchFocus.addListener(() {
      if (!_searchFocus.hasFocus && _showSearch) {
        _toggleSearch(false);
      }
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _toggleSearch(bool value) {
    setState(() => _showSearch = value);
    if (value) {
      Future.microtask(() => _searchFocus.requestFocus());
    } else {
      _searchCtrl.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: ModernAppBar(
        title: 'Home',
        subtitle: 'Welcome back,',
        actions: [
          IconButton(
            onPressed: () => _toggleSearch(true),
            icon: const Icon(Icons.search),
            tooltip: 'Search',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
            tooltip: 'Notifications',
          ),
          if (_showSearch)
            IconButton(
              onPressed: () => _toggleSearch(false),
              icon: const Icon(Icons.close),
              tooltip: 'Close search',
            ),
        ],
        bottom: _showSearch
            ? PreferredSize(
                preferredSize: const Size.fromHeight(64),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: TextField(
                    controller: _searchCtrl,
                    focusNode: _searchFocus,
                    decoration: InputDecoration(
                      hintText: 'Search anything...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: scheme.surfaceContainerHighest,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                    ),
                    textInputAction: TextInputAction.search,
                    onSubmitted: (q) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('Search: $q')));
                    },
                    onTapOutside: (_) => _toggleSearch(false),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              )
            : null,
      ),
      body: _showSearch
          ? _buildSearchResults()
          : Container(
            padding: EdgeInsets.all(8),
            child: Column(
              spacing: 16,
              children: [
                Column(
                  children: [
                    Text("dawpawldp")
                  ],
                )
              ],
            ),
          ),
    );
  }

  Widget _buildSearchResults() {
    final results = _dummyData
        .where(
          (item) => item.toLowerCase().contains(_searchCtrl.text.toLowerCase()),
        )
        .toList();

    return results.isEmpty
        ? const Center(child: Text('No results'))
        : ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            itemBuilder: (context, index) => ListTile(
              title: Text(results[index]),
              leading: const Icon(Icons.search),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Selected: ${results[index]}')),
                );
              },
            ),
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemCount: results.length,
          );
  }
}
