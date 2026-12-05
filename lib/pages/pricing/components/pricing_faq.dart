import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../data/model/faq.dart';
import '../../../widgets/section_title.dart';
import '../pricing_data.dart';
import 'ask_question_card.dart';

class PricingFaq extends StatefulComponent {
  const PricingFaq({super.key});

  @override
  State<PricingFaq> createState() => _PricingFaqState();
}

class _PricingFaqState extends State<PricingFaq> {
  int? _openIndex = 0;

  @override
  Component build(BuildContext context) {
    final faqs = PricingData.faqs;

    return section(classes: 'self-stretch', [
      SectionTitle(PricingData.faqSection),
      div(
        classes:
            'flex flex-col items-start gap-20 l:flex-row l:gap-30 d:gap-50 self-stretch',
        [
          div(
            classes:
                'flex-1 self-stretch rounded-xl border border-green-85 bg-green-95 p-30 l:p-50 d:p-60',
            [
              div(classes: 'flex flex-col gap-[22px] d:gap-[28px]', [
                for (var i = 0; i < faqs.length; i++)
                  _FaqAccordionItem(
                    data: faqs[i],
                    index: i,
                    isOpen: _openIndex == i,
                    onToggle: () {
                      setState(() {
                        _openIndex = _openIndex == i ? null : i;
                      });
                    },
                  ),
              ]),
            ],
          ),
          AskQuestionCard(classes: 'w-full l:w-[413px] d:w-[518px] shrink-0'),
        ],
      ),
    ]);
  }
}

class _FaqAccordionItem extends StatelessComponent {
  const _FaqAccordionItem({
    required this.data,
    required this.index,
    required this.isOpen,
    required this.onToggle,
  });

  final FaqEntry data;
  final int index;
  final bool isOpen;
  final VoidCallback onToggle;

  @override
  Component build(BuildContext context) {
    final answerId = 'faq-answer-$index';

    return div(classes: 'border-b border-green-85 last:border-b-0', [
      h3(classes: 'text-start', [
        button(
          type: ButtonType.button,
          classes: 'flex w-full items-center gap-20 text-left',
          attributes: {
            'aria-expanded': isOpen.toString(),
            'aria-controls': answerId,
          },
          onClick: onToggle,
          [
            span(
              classes:
                  'flex-1 py-[12px] text-start text-[16px] l:text-[18px] d:text-[20px] font-semibold leading-[150%] text-gray-15',
              [Component.text(data.question)],
            ),
            span(
              classes:
                  'flex size-40 l:size-48 shrink-0 items-center justify-center rounded-md bg-dark-green-20 font-icon text-[20px] l:text-[24px] text-white',
              attributes: {'aria-hidden': 'true'},
              [Component.text(isOpen ? 'close' : 'add')],
            ),
          ],
        ),
      ]),
      div(
        id: answerId,
        classes: 'pb-20 l:pb-24',
        attributes: isOpen ? null : {'hidden': ''},
        [
          p(
            classes:
                'text-start text-[14px] l:text-[16px] d:text-[18px] font-medium leading-[150%] text-gray-20',
            [Component.text(data.answer)],
          ),
        ],
      ),
    ]);
  }
}
