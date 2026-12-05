import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'avatar.dart';

class ListTile extends StatelessComponent {
  const ListTile({
    required this.leading,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final String leading;
  final String title;
  final String subtitle;

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          'flex bg-green-97 self-stretch gap-20 flex-col items-end l:items-center max-l:justify-center t:flex-row p-16 d:p-20 border border-green-90 rounded-[10px] d:rounded-xl ',
      [
        div(
          classes:
              "flex items-center gap-10 grow shrink-0 self-stretch d:gap-16 l:gap-14",
          [
            Avatar(leading, alt: title),
            div(classes: "flex flex-col items-start grow shrink-0", [
              p(
                classes:
                    "text-start text-[14px] l:text-[16px] d:text-[18px] font-semibold leading-[150%] text-gray-15",
                [Component.text(title)],
              ),
              p(classes: "text-start", [Component.text(subtitle)]),
            ]),
          ],
        ),
      ],
    );
  }
}
