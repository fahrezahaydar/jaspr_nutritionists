import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import 'package:universal_web/web.dart';

import '../../../data/model/plan.dart';

class PricingGrid extends StatelessComponent {
  const PricingGrid(this.children);
  final List<Component> children;
  @override
  Component build(BuildContext context) {
    return div(
      attributes: {"data-plan": "monthly"},
      classes:
          "flex flex-col items-center self-stretch gap-30 lg:gap-40 2xl:gap-50",
      [
        div(classes: 'flex flex-col items-center gap-10 2xl:gap-14', [
          div(classes: "flex items-center p-10 rounded-lg border border-green-80", [
            button(
              attributes: {"data-plan": "monthly"},
              classes:
                  "flex px-24 py-10 items-center justify-center rounded-md text-gray-30 data-[plan=monthly]:bg-dark-green-20 hover:bg-dark-green-80 data-[plan=monthly]:text-white font-sans text-[14px] leading-[150%] font-semibold ",
              onClick: () => changePlan("monthly"),
              [Component.text("Monthly")],
            ),
            button(
              attributes: {"data-plan": "monthly"},
              onClick: () => changePlan("yearly"),
              classes:
                  "flex px-24 py-10 items-center justify-center rounded-md text-gray-30 data-[plan=yearly]:bg-dark-green-20 hover:bg-dark-green-80 data-[plan=yearly]:text-white font-sans text-[14px] leading-[150%] font-semibold ",
              [Component.text("Yearly")],
            ),
          ]),
          p(classes: "max-2xl:text-[16px]", [
            Component.text("Save 50% on Yearly"),
          ]),
        ]),
        div(
          classes: 'grid grid-cols-1 gap-[20px] 2xl:gap-[30px] xl:grid-cols-3',
          children,
        ),
      ],
    );
  }

  void changePlan(String value) {
    var elements = document.querySelectorAll('[data-plan]');

    for (var i = 0; i < elements.length; i++) {
      var test = elements.item(i) as HTMLElement;
      test.dataset["plan"] = value;
    }
  }
}

class PricingCard extends StatelessComponent {
  const PricingCard(this.data);
  final Plan data;
  @override
  Component build(BuildContext context) {
    return div(
      classes:
          'flex flex-col p-30 xl:p-40 2xl:p-50 items-start gap-24 xl:gap-30 2xl:gap-40 justify-between self-stretch rounded-[10px] 2xl:rounded-xl border border-green-90 bg-green-95',
      [
        div(classes: "flex flex-col items-start self-stretch", [
          span(
            classes:
                "self-stretch text-[22px] lg:text-2xl 2xl:text-3xl font-semibold leading-[150%] text-gray-15",
            [Component.text(data.title)],
          ),
          p(classes: "text-start self-stretch ", [Component.text(data.label)]),
        ]),
        p(classes: "text-start self-stretch text-gray-15", [
          Component.text(data.subtitle),
        ]),
        div(
          attributes: {"data-plan": "monthly"},
          classes:
              "data-[plan=yearly]:hidden flex items-center justify-center gap-2",
          [
            span(
              classes:
                  "text-[40px] 2xl:text-[50px] font-bold leading-none text-dark-green-25",
              [Component.text(data.price.monthly)],
            ),
            span(
              classes:
                  "text-[16px] 2xl:text-[18px] font-medium leading-[150%] text-gray-20",
              [Component.text("/monthly")],
            ),
          ],
        ),
        div(
          attributes: {"data-plan": "monthly"},
          classes:
              "data-[plan=monthly]:hidden flex items-center justify-center gap-2",
          [
            span(
              classes:
                  " text-[40px] 2xl:text-[50px] font-bold leading-none text-dark-green-25",
              [Component.text(data.price.yearly)],
            ),
            span(
              classes:
                  " text-[16px] 2xl:text-[18px] font-medium leading-[150%] text-gray-20",
              [Component.text("/yearly")],
            ),
          ],
        ),
        Link(
          to: '/pricing',
          classes: 'btn-primary flex items-center justify-center self-stretch',
          child: Component.text("Choose Plan"),
        ),
      ],
    );
  }
}
