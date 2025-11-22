import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/crypto.dart';

final _priceFmt = NumberFormat.currency(locale: 'en_US', symbol: '\$');
final _numFmt = NumberFormat.compact();

class DetailPage extends StatelessWidget {
  final Crypto crypto;
  const DetailPage({Key? key, required this.crypto}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colorChange = crypto.change24h >= 0 ? Colors.greenAccent : Colors.redAccent;
    return Scaffold(
      backgroundColor: const Color(0xFF080812),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('${crypto.name} (${crypto.symbol})', style: const TextStyle(color: Colors.white54)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Hero(tag: 'icon_${crypto.id}',
              child: CircleAvatar(
                radius: 54,
                backgroundColor: Colors.white10,
                child: Image.asset(
                  'assets/icons/${crypto.symbol.toLowerCase()}.png',
                  width: 70, height: 70,
                  errorBuilder: (c, o, s) => Text(crypto.symbol, style: const TextStyle(color: Colors.white)),
                ),
              )),
            const SizedBox(height: 12),
            Text(_priceFmt.format(crypto.priceUsd), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('${crypto.change24h.toStringAsFixed(2)}%', style: TextStyle(color: colorChange, fontSize: 16)),
            const SizedBox(height: 18),

            // info card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF111827).withOpacity(0.6),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  _infoRow('Market Cap', _numFmt.format(crypto.marketCapUsd)),
                  const Divider(color: Colors.white12),
                  _infoRow('24h Volume', _numFmt.format(crypto.volume24h)),
                  const Divider(color: Colors.white12),
                  _infoRow('Supply', _numFmt.format(crypto.supply)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // placeholder for chart or other stats
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(child: Text('Chart (upgrade later)', style: TextStyle(color: Colors.white54))),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(label, style: TextStyle(color: Colors.white70)), Text(value, style: TextStyle(color: Colors.white))],
    );
  }
}
