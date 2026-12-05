import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../pricing_data.dart';
import 'billing_period.dart';
import 'billing_toggle.dart';
import 'pricing_plan_card.dart';

class PricingPlans extends StatefulComponent {
  const PricingPlans({super.key});

  @override
  State<PricingPlans> createState() => _PricingPlansState();
}

class _PricingPlansState extends State<PricingPlans> {
  BillingPeriod _billing = BillingPeriod.monthly;

  @override
  Component build(BuildContext context) {
    final plans = PricingData.plans;

    return section(classes: 'self-stretch', [
      div(classes: 'flex flex-col items-center gap-40 l:gap-50 self-stretch', [
        BillingToggle(
          value: _billing,
          onChanged: (billing) {
            setState(() {
              _billing = billing;
            });
          },
        ),
        div(
          classes:
              'grid grid-cols-1 items-start gap-20 l:grid-cols-3 d:gap-30 self-stretch',
          [
            for (final plan in plans)
              PricingPlanCard(plan: plan, billing: _billing),
          ],
        ),
      ]),
    ]);
  }
}
