import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'billing_period.dart';

class BillingToggle extends StatelessComponent {
  const BillingToggle({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final BillingPeriod value;
  final ValueChanged<BillingPeriod> onChanged;

  @override
  Component build(BuildContext context) {
    return div(classes: 'flex flex-col items-center gap-[14px]', [
      div(
        classes:
            'flex items-center rounded-lg border border-green-80 bg-green-97 p-10',
        attributes: {'role': 'group', 'aria-label': 'Billing period'},
        [
          _buildButton('Monthly', BillingPeriod.monthly),
          _buildButton('Yearly', BillingPeriod.yearly),
        ],
      ),
      p(classes: 'text-[16px] l:text-[18px] font-medium text-gray-30', [
        Component.text('Save 50% on Yearly'),
      ]),
    ]);
  }

  Component _buildButton(String label, BillingPeriod period) {
    final active = value == period;
    return button(
      type: ButtonType.button,
      classes:
          'flex items-center justify-center rounded-md px-24 py-10 text-[14px] l:text-[18px] font-semibold ${active ? 'bg-dark-green-20 text-white' : 'text-gray-30 hover:bg-dark-green-25 hover:text-white'}',
      attributes: {'aria-pressed': active.toString()},
      onClick: () => onChanged(period),
      [Component.text(label)],
    );
  }
}
