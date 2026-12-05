enum BillingPeriod { monthly, yearly }

extension BillingPeriodLabel on BillingPeriod {
  String get label => this == BillingPeriod.monthly ? '/monthly' : '/yearly';
}
