import '../../data/model/faq.dart';
import '../../data/model/header.dart';
import '../../data/model/plan.dart';
import '../../data/raw/pricing_raw.dart';

class PricingData {
  static Header get header => Header.fromMap(pricingHero);
  static Header get faqSection => Header.fromMap(faqHeader);
  static Header get askQuestion => Header.fromMap(pricingCTA);
  static String get askButtonText =>
      pricingCTA['buttonText'] ?? 'Ask A Question';

  static List<Plan> get plans =>
      pricingList.map((plan) => Plan.fromMap(plan)).toList();

  static List<PlanFeature> get comparison =>
      features.map((feature) => PlanFeature.fromMap(feature)).toList();

  static List<FaqEntry> get faqs =>
      faqData.map((faq) => FaqEntry.fromMap(faq)).toList();
}
