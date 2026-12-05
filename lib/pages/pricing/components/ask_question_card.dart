import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../pricing_data.dart';

class AskQuestionCard extends StatelessComponent {
  const AskQuestionCard({this.classes = '', super.key});

  final String classes;

  @override
  Component build(BuildContext context) {
    final data = PricingData.askQuestion;
    return div(
      classes:
          'flex flex-col items-center justify-center gap-30 l:gap-50 rounded-xl border border-green-85 bg-green-95 px-6 py-[50px] l:px-6 l:py-[60px] d:px-[30px] d:py-[80px] $classes',
      [
        img(
          alt: '',
          classes: 'size-20 l:size-[100px] d:size-[120px]',
          src: 'images/petals_primary.svg',
        ),
        div(classes: 'flex flex-col gap-2 text-center', [
          h3(
            classes:
                'text-center text-[22px] l:text-[28px] d:text-[34px] font-semibold leading-[150%] text-dark-green-20',
            [Component.text(data.title)],
          ),
          p(
            classes:
                'text-center text-[14px] l:text-[16px] d:text-[18px] font-medium leading-[150%] text-gray-20',
            [Component.text(data.subtitle)],
          ),
        ]),
        Link(
          to: '/contact-us',
          classes:
              'btn-primary flex min-w-[135px] items-center justify-center px-7 py-[14px] d:py-[18px] text-center text-[14px] d:text-[18px]',
          child: Component.text(PricingData.askButtonText),
        ),
      ],
    );
  }
}
