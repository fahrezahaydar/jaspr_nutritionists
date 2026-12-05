import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../data/model/export.dart';
import '../../data/raw/process.raw.dart';
import '../../widgets/common_card.dart';
import '../../widgets/page_header.dart';
import '../../widgets/section_title.dart';
import '../../widgets/cta.dart';

class Process extends StatelessComponent {
  const Process({super.key});
  static Header get header => Header.fromMap(process);
  static Header get sectionTitle1 => Header.fromMap(howItWork);
  static Header get processCTA => Header.fromMap(cta);
  static List<Content> get details => Content.fromMap(processDetail);

  @override
  Component build(BuildContext context) {
    return div(classes: "page py-50 l:py-80 d:py-100", [
      PageHeader(header),
      section([
        SectionTitle(sectionTitle1),
        div(classes: "grid grid-cols-1 gap-20 t-xl:gap-30 t-xl:grid-cols-2", [
          for (var i = 0; i < details.length; i++)
            div(
              classes:
                  "flex flex-col self-stretch -space-y-48 t-xl:-space-68 d:-space-y-90",
              [
                div(
                  classes:
                      "text-start text-dark-green-40 text-[80px] t-xl:text-[100px] d:text-[150px] leading-[150%]",
                  [Component.text("${(i + 1) < 10 ? "0${i + 1}" : i + 1}")],
                ),
                CommonCard(details[i]),
              ],
            ),
        ]),
      ]),
      CTA(processCTA, buttonText: "Join Us Now"),
    ]);
  }
}
