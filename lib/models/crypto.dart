class Crypto {
  final String id;
  final int rank;
  final String name;
  final String symbol;
  final double priceUsd;
  final double change24h;
  final double marketCapUsd;
  final double volume24h;
  final double supply;

  Crypto({
    required this.id,
    required this.rank,
    required this.name,
    required this.symbol,
    required this.priceUsd,
    required this.change24h,
    required this.marketCapUsd,
    required this.volume24h,
    required this.supply,
  });

  factory Crypto.fromJson(Map<String, dynamic> json) {
    // helper to parse numeric fields that may be sent as string or number
    double parseDouble(dynamic v) {
      if (v == null) return 0;
      if (v is double) return v;
      if (v is int) return v.toDouble();
      if (v is String) return double.tryParse(v) ?? 0;
      return 0;
    }

    int parseInt(dynamic v) {
      if (v == null) return 0;
      if (v is int) return v;
      if (v is String) return int.tryParse(v) ?? 0;
      if (v is double) return v.toInt();
      return 0;
    }

    return Crypto(
      id: json['id']?.toString() ?? '',
      rank: parseInt(json['rank'] ?? json['rank']),
      name: json['name'] ?? '',
      symbol: json['symbol'] ?? '',
      priceUsd: parseDouble(json['price_usd'] ?? json['priceUsd'] ?? json['price']),
      change24h: parseDouble(json['percent_change_24h'] ?? json['percent_change_24h']),
      marketCapUsd: parseDouble(json['market_cap_usd'] ?? json['market_cap_usd']),
      volume24h: parseDouble(json['volume24'] ?? json['volume24h'] ?? json['volume_24h']),
      supply: parseDouble(json['tsupply'] ?? json['supply'] ?? 0),
    );
  }
}
