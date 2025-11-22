import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/crypto.dart';
import '../pages/detail_page.dart';

final _priceFmt = NumberFormat.currency(locale: 'en_US', symbol: '\$');

class CryptoTile extends StatelessWidget {
  final Crypto crypto;
  const CryptoTile({Key? key, required this.crypto}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colorChange = crypto.change24h >= 0 ? Colors.greenAccent : Colors.redAccent;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 400),
            pageBuilder: (_, __, ___) => DetailPage(crypto: crypto),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF111827).withOpacity(0.6),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Row(
          children: [
            // icon
            Hero(
              tag: 'icon_${crypto.id}',
              child: CircleAvatar(
                radius: 24,
                backgroundColor: Colors.white10,
                child: ClipOval(
                  child: Image.asset(
                    'assets/icons/${crypto.symbol.toLowerCase()}.png',
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                    errorBuilder: (c, o, s) =>
                        Text(crypto.symbol.substring(0, 1), style: const TextStyle(color: Colors.white)),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // name & symbol
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${crypto.rank}. ${crypto.name}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(crypto.symbol, style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),

            // price & change
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(_priceFmt.format(crypto.priceUsd),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('${crypto.change24h.toStringAsFixed(2)}%',
                    style: TextStyle(color: colorChange, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
