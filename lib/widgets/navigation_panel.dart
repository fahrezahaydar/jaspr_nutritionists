import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class NavigationPanel extends StatelessComponent {
  const NavigationPanel({
    required this.leftClick,
    required this.rightClick,
    required this.currentIndex,
    required this.totalItems,
    this.classes = "",
  });

  final void Function()? leftClick;
  final void Function()? rightClick;
  final String currentIndex;
  final String totalItems;
  final String classes;

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          "flex items-center justify-center gap-20 self-stretch d:gap-30 $classes",
      [
        button(
          type: ButtonType.button,
          classes:
              "flex font-icon leading-none p-10 d:p-12 d:rounded-[8px] rounded-[6px] border border-green-90 bg-green-95 text-gray-20 text-[28px] hover:bg-green-85",
          attributes: {'aria-label': 'Previous'},
          onClick: leftClick,
          [Component.text("chevron_left")],
        ),
        p(
          classes: "flex gap-4 font-light",
          attributes: {'aria-live': 'polite'},
          [
            Component.text(currentIndex),
            Component.text("/"),
            Component.text(totalItems),
          ],
        ),
        button(
          type: ButtonType.button,
          classes:
              "flex leading-none font-icon p-10 d:p-12 d:rounded-[8px] rounded-[6px] border border-green-90 text-gray-20 text-[28px] bg-green-95 hover:bg-green-85",
          attributes: {'aria-label': 'Next'},
          onClick: rightClick,
          [Component.text("chevron_right")],
        ),
      ],
    );
  }
}
