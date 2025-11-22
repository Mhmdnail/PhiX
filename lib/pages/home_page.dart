import 'package:flutter/material.dart';
import '../models/crypto.dart';
import '../services/api_service.dart';
import '../widgets/crypto_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Crypto>> futureList;
  final ApiService api = ApiService();
  List<Crypto> _cache = [];
  List<Crypto> filtered = [];
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    futureList = api.fetchCryptos();
    futureList.then((list) {
      setState(() {
        _cache = list;
        filtered = list;
      });
    }).catchError((e){
      // error handled in FutureBuilder too
    });
  }

  void search(String q) {
    setState(() {
      filtered = _cache.where((c) =>
        c.name.toLowerCase().contains(q.toLowerCase()) ||
        c.symbol.toLowerCase().contains(q.toLowerCase())).toList();
    });
  }

  Future<void> _refresh() async {
    setState(() {
      _isRefreshing = true;
      futureList = api.fetchCryptos();
    });
    try {
      final fresh = await futureList;
      setState(() {
        _cache = fresh;
        filtered = fresh;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to refresh: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isRefreshing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080812),
      appBar: AppBar(
        title: Text('PhiX', style: TextStyle(color: Colors.white54)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          _isRefreshing
              ? Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(Colors.white),
                        ),
                      ),
                    ),
                  ),
                )
              : IconButton(
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Refresh',
                  onPressed: _refresh,
                ),
        ],
      ),
      body: Column(
        children: [
          // search
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: search,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF0E1724),
                hintText: 'Search coin...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Colors.white54),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),

          Expanded(
            child: FutureBuilder<List<Crypto>>(
              future: futureList,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
                }
                final list = filtered;
                if (list.isEmpty) {
                  return const Center(child: Text('No results', style: TextStyle(color: Colors.white)));
                }
                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 6, bottom: 14),
                    itemCount: list.length,
                    itemBuilder: (ctx, i) => CryptoTile(crypto: list[i]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
