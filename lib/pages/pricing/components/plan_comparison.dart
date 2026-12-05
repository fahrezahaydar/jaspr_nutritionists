import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../pricing_data.dart';

class PlanComparison extends StatelessComponent {
  const PlanComparison({super.key});

  @override
  Component build(BuildContext context) {
    final plans = PricingData.plans;
    final rows = PricingData.comparison;

    return section(classes: 'self-stretch', [
      div(classes: 'flex flex-col gap-10 self-stretch', [
        div(
          classes:
              'overflow-x-auto rounded-[10px] border border-green-85 bg-green-95 p-30 l:p-50',
          [
            table(
              classes:
                  'w-full min-w-[800px] l:min-w-0 table-fixed border-separate border-spacing-0',
              [
                caption(classes: 'sr-only', [
                  Component.text('Plan feature comparison'),
                ]),
                thead([
                  tr([
                    th(
                      classes:
                          'w-[170px] l:w-[42%] bg-green-95 pb-20 pr-0 l:pr-30 text-left align-bottom',
                      [
                        div(
                          classes:
                              'rounded-lg bg-dark-green-20 px-20 py-20 l:px-30 text-left text-[16px] l:text-[20px] d:text-[22px] font-medium whitespace-nowrap text-white',
                          [Component.text('Features')],
                        ),
                      ],
                    ),
                    for (final plan in plans)
                      th(
                        classes:
                            'w-[210px] l:w-[19.33%] pb-20 px-30 text-center align-bottom',
                        [
                          div(
                            classes:
                                'rounded-lg bg-dark-green-20 px-20 py-20 text-center text-[16px] l:text-[18px] d:text-[22px] font-medium whitespace-nowrap text-white',
                            [Component.text(plan.title)],
                          ),
                        ],
                      ),
                  ]),
                ]),
                tbody([
                  for (final row in rows)
                    tr([
                      td(
                        classes:
                            'sticky left-0 z-10 bg-green-95 border-b border-green-85 py-20 l:py-30 pr-0 l:pr-30 text-left',
                        [
                          p(
                            classes:
                                'text-start text-[14px] l:text-[16px] d:text-[18px] font-medium leading-[150%] text-gray-20',
                            [Component.text(row.title)],
                          ),
                        ],
                      ),
                      for (final included in [
                        row.basic,
                        row.premium,
                        row.ultimate,
                      ])
                        td(
                          classes:
                              'border-b border-l border-green-85 px-30 py-20 l:py-30 text-center',
                          [_buildStatus(included)],
                        ),
                    ]),
                ]),
              ],
            ),
          ],
        ),
        p(
          classes: 'l:hidden text-center text-[12px] font-medium text-gray-40',
          [Component.text('Swipe to compare plans')],
        ),
      ]),
    ]);
  }

  Component _buildStatus(bool included) {
    return span(classes: 'inline-flex items-center justify-center', [
      span(classes: 'sr-only', [
        Component.text(included ? 'Included' : 'Not included'),
      ]),
      span(
        classes:
            'flex size-40 items-center justify-center rounded-lg font-icon text-[20px] text-gray-15 ${included ? 'bg-green-70' : 'bg-green-90'}',
        attributes: {'aria-hidden': 'true'},
        [Component.text(included ? 'check' : 'close')],
      ),
    ]);
  }
}
