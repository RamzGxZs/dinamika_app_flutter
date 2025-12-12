import 'dart:convert';
import 'package:dinamika_app_flutter/func/currentcy_formater.dart';
import 'package:dinamika_app_flutter/func/formatted_date.dart';
import 'package:dinamika_app_flutter/widgets/chart.dart';
import 'package:dinamika_app_flutter/widgets/sales_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:dinamika_app_flutter/widgets/modern_app_bar.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? range = 'Daily';
  String? period = 'Current';

  List<String> nameRange = ['Daily', 'Monthly', 'Yearly'];
  List<String> namePeriod = ['Current', 'All'];
  Map<String, dynamic> data = {};
  bool loading = false;

  Future<void> fetchData() async {
    setState(() {
      loading = true;
    });
    final url =
        'https://dinamikapos.vercel.app/api/recaps/get?range=${range!.toLowerCase()}&scope=${period!.toLowerCase()}';

    if (kDebugMode) print("Fetching: $url");

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      setState(() {
        data = decoded;
        loading = false;
      });

      if (kDebugMode) {
        // print("=== DATA FETCHED ===");
        // print(decoded);
        // print(data);
      }
    } else {
      throw Exception("Error Fetching Data: ${response.statusCode}");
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
        title: 'Home',
        subtitle: 'Welcome back,',
        actions: [
          IconButton(
            onPressed: () => {},
            icon: const Icon(Icons.search),
            tooltip: 'Search',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
            tooltip: 'Notifications',
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        child: ListView(
          primary: true,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sales Summary",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  // ignore: prefer_interpolation_to_compose_strings
                  '$range | $period | ${loading ? '......' : formattedDate(data['availableRange']['start']) + ' - ' + formattedDate(data['availableRange']['end'])}',
                ),
                const SizedBox(height: 24),
                Row(
                  spacing: 16,
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: range,
                        decoration: const InputDecoration(
                          // label: Text('Range'),
                          border: OutlineInputBorder(),
                        ),
                        items: nameRange.map((item) {
                          return DropdownMenuItem<String>(
                            value: item,
                            child: Text(item),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            range = value;
                            fetchData();
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: period,
                        decoration: const InputDecoration(
                          // label: Text('Period'),
                          border: OutlineInputBorder(),
                        ),
                        items: namePeriod.map((item) {
                          return DropdownMenuItem<String>(
                            value: item,
                            child: Text(item),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            period = value;
                          });
                          fetchData();
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Column(
                  spacing: 16,
                  children: [
                    salesCard(
                      title: 'Total Sales',
                      totalFormatted: loading
                          ? '........'
                          : currentcy(data['summary']['totalSales'].toDouble()),
                      subtitle:
                          'Transaction:  ${loading ? '-' : data['summary']['totalTransactions']}',
                    ),
                    salesCard(
                      title: 'Average total reciept',
                      totalFormatted: loading
                          ? '........'
                          : currentcy(
                              data['summary']['averageTicket'].toDouble(),
                            ),
                      subtitle: 'Average reciept of $range',
                    ),
                    salesChart(
                      data: loading ? [] : data['data'],
                      loading: loading,
                    ),
                  ],
                ),
              ],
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
