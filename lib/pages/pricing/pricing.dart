import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../widgets/page_header.dart';
import 'components/plan_comparison.dart';
import 'components/pricing_faq.dart';
import 'components/pricing_plans.dart';
import 'pricing_data.dart';

class Pricing extends StatelessComponent {
  const Pricing({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'page py-50 l:py-80 d:py-100 gap-50 l:gap-80 d:gap-[100px]',
      [
        PageHeader(PricingData.header),
        div(
          classes:
              'flex flex-col items-center self-stretch gap-50 l:gap-[100px] d:gap-[150px]',
          [const PricingPlans(), const PlanComparison(), const PricingFaq()],
        ),
      ],
    );
  }
}
