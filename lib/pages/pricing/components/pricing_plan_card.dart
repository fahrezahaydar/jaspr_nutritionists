import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../../../data/model/plan.dart';
import 'billing_period.dart';

class PricingPlanCard extends StatelessComponent {
  const PricingPlanCard({required this.plan, required this.billing, super.key});

  final Plan plan;
  final BillingPeriod billing;

  @override
  Component build(BuildContext context) {
    final price = billing == BillingPeriod.monthly
        ? plan.price.monthly
        : plan.price.yearly;
    final planSlug = plan.title.toLowerCase().replaceAll(' ', '-');

    return div(
      classes:
          'flex flex-col gap-24 l:gap-30 d:gap-40 rounded-[10px] border border-green-85 bg-green-95 p-30 l:p-40 d:p-50',
      [
        div(classes: 'flex flex-col gap-2', [
          h2(
            classes:
                'text-start text-[22px] l:text-[24px] d:text-[30px] font-semibold leading-[150%] text-gray-15',
            [Component.text(plan.title)],
          ),
          p(
            classes:
                'text-start text-[14px] l:text-[16px] d:text-[18px] font-medium leading-[150%] text-gray-30',
            [Component.text(plan.label)],
          ),
        ]),
        div(classes: 'flex flex-col gap-20', [
          if (plan.features.isNotEmpty)
            div(
              classes:
                  'overflow-hidden rounded-lg border border-green-85 bg-green-90',
              [
                for (var i = 0; i < plan.features.length; i++)
                  div(
                    classes:
                        'border-b border-green-85 px-20 py-20 d:px-24 last:border-b-0',
                    [
                      p(
                        classes:
                            'text-start text-[14px] l:text-[16px] d:text-[18px] font-medium leading-[150%] text-gray-20',
                        [Component.text(plan.features[i])],
                      ),
                    ],
                  ),
              ],
            ),
          if (plan.special != null && plan.special!.isNotEmpty)
            div(classes: 'rounded-lg bg-dark-green-20 p-20 d:p-24', [
              p(
                classes:
                    'text-start text-[14px] l:text-[16px] d:text-[18px] font-medium leading-[150%] text-white',
                [Component.text(plan.special!)],
              ),
            ]),
        ]),
        div(classes: 'mt-auto flex flex-col gap-20 d:gap-[33px]', [
          div(classes: 'flex items-end gap-2', [
            span(
              classes:
                  'text-[40px] d:text-[50px] font-bold leading-none text-dark-green-25',
              [Component.text(price)],
            ),
            span(
              classes:
                  'text-[14px] l:text-[16px] d:text-[18px] font-medium leading-[150%] text-gray-20',
              [Component.text(billing.label)],
            ),
          ]),
          Link(
            to: '/contact-us?plan=$planSlug&billing=${billing.name}',
            classes:
                'btn-primary flex items-center justify-center self-stretch text-center text-[14px] l:text-[16px] d:text-[18px]',
            child: Component.text('Choose Plan'),
          ),
        ]),
      ],
    );
  }
}
