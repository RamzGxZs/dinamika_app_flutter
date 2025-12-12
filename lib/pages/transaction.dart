import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:dinamika_app_flutter/widgets/modern_app_bar.dart';
import 'package:http/http.dart' as http;

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  final _categories = const ['Drinks', 'Food', 'Snacks', 'Grocery', 'Dessert'];

  String activeCategrory = 'Drinks';
  bool loading = false;

  List<dynamic> data = [];

  Future<void> fetchData() async {
    setState(() => loading = true);

    final box = Hive.box('cacheBox');
    const cacheKey = 'products_cache';
    const cacheTimeKey = 'products_cache_time';
    const ttl = Duration(minutes: 10);

    final cached = box.get(cacheKey);
    final cachedTimeMillis = box.get(cacheTimeKey); // int (epoch millis)

    bool cacheValid = false;
    if (cached != null && cachedTimeMillis is int) {
      final cachedTime = DateTime.fromMillisecondsSinceEpoch(cachedTimeMillis);
      final age = DateTime.now().difference(cachedTime);
      cacheValid = age <= ttl;
    }

    // ✅ kalau cache valid: tampilkan & stop (no API)
    if (cacheValid) {
      if (kDebugMode) print("✅ cache hit (valid, skip API)");
      setState(() {
        data = cached;
        loading = false;
      });
      return;
    }

    // ✅ kalau cache ada tapi expired: boleh tampilkan dulu biar cepat, lalu fetch
    if (cached != null) {
      if (kDebugMode) print("🟠 cache hit (expired, will refresh)");
      setState(() {
        data = cached;
        loading = true; // masih loading karena kita refresh
      });
    } else {
      if (kDebugMode) print("🟡 cache miss (hit API)");
    }

    final url = Uri.parse('https://dinamikapos.vercel.app/api/product/get');
    if (kDebugMode) print("🌐 fetching data $url");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        await box.put(cacheKey, decoded);
        await box.put(cacheTimeKey, DateTime.now().millisecondsSinceEpoch);

        setState(() {
          data = decoded;
          loading = false;
        });

        if (kDebugMode) print("✅ fetched & cached!");
      } else {
        setState(() => loading = false);
        if (kDebugMode) print("❌ fetch failed: ${response.statusCode}");
      }
    } catch (e) {
      setState(() => loading = false);
      if (kDebugMode) print("❌ fetch error: $e");
    }
  }

  Future<void> forceRefresh() async {
    setState(() {
      loading = true;
    });

    
    try {
      
    } catch (e) {
      if(kDebugMode) {
        print(e);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ModernAppBar(
        title: 'Transactions',
        subtitle: 'Track & manage',
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined),
            tooltip: 'Shopping Cart',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              spacing: 5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Transactions",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text("Choose category to begin a transactions"),
              ],
            ),
            SizedBox(
              height: 32, // bound the horizontal list so it doesn't overflow
              child: Scrollbar(
                thumbVisibility: true,
                interactive: true,
                trackVisibility: true,
                child: ListView.separated(
                  physics: ClampingScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (context, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final label = _categories[index];
                    final scheme = Theme.of(context).colorScheme;
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        backgroundColor: scheme.primaryContainer,
                        foregroundColor: scheme.onPrimaryContainer,
                        side: BorderSide(color: scheme.primary),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(label),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          fetchData();
        },
        child: Icon(Icons.refresh),
      ),
    );
  }
}
