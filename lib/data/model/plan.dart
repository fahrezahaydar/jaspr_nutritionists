class Plan {
  final String title;
  final String label;
  final String subtitle;
  final Price price;
  final List<String> features;
  final String? special;

  Plan({
    required this.title,
    required this.label,
    required this.subtitle,
    required this.price,
    this.features = const [],
    this.special,
  });

  factory Plan.fromMap(Map<String, dynamic> map) {
    return Plan(
      title: map['title'] ?? '',
      label: map['label'] ?? '',
      subtitle: map['subtitle'] ?? '',
      price: Price.fromMap(map['price'] ?? {}),
      features: (map['features'] as List?)?.cast<String>() ?? const [],
      special: map['special'] as String?,
    );
  }
}

class Price {
  final String yearly;
  final String monthly;

  Price({required this.yearly, required this.monthly});

  factory Price.fromMap(Map<String, dynamic> map) {
    return Price(yearly: map['yearly'] ?? '', monthly: map['monthly'] ?? '');
  }
}

class PlanFeature {
  final String title;
  final bool basic;
  final bool premium;
  final bool ultimate;

  PlanFeature({
    required this.title,
    required this.basic,
    required this.premium,
    required this.ultimate,
  });

  factory PlanFeature.fromMap(Map<String, dynamic> map) {
    return PlanFeature(
      title: map['Features'] ?? '',
      basic: map['Basic Plan'] ?? false,
      premium: map['Premium Plan'] ?? false,
      ultimate: map['Ultimate Plan'] ?? false,
    );
  }
}
