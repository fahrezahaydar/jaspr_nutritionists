import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/model/header.dart';

class PageHeader extends StatelessComponent {
  const PageHeader(this.header);
  final Header header;
  @override
  Component build(BuildContext context) {
    return section(classes: "self-stretch", [
      div(
        classes:
            "flex relative overflow-clip flex-col items-center self-stretch border border-green-85 bg-green-95 p-30 l:p-80 d:p-100 gap-30 l:gap-60 d:gap-80 rounded-t-[10px] d:rounded-t-xl",
        [
          img(
            alt: '',
            width: 1000,
            height: 507,
            attributes: {'decoding': 'async'},
            classes:
                "absolute self-stretch w-420 l:w-650 d:w-750 left-[50%] -translate-x-1/2 -top-48 z-0",
            src: "images/svg/plus_bg.webp",
          ),
          div(
            classes:
                "flex p-14 z-1 d:p-20 items-center rounded-[10px] d:rounded-xl border-3 d:border-4 bg-linear-0 from-transparent to-green-70 border-white ",
            [
              img(
                alt: '',
                classes: "size-34 t-xl:size-40 d:size-50",
                src: "images/petals_primary.svg",
              ),
            ],
          ),
          div(classes: "flex flex-col self-stretch gap-6 t-xl:gap-10 d:gap-20", [
            h1(
              classes:
                  "self-stretch text-[28px] leading-[150%] l:text-[38px] d:text-[48px] text-gray-15",
              [Component.text(header.title)],
            ),
            p(classes: "text-gray-20 self-stretch", [
              Component.text(header.subtitle),
            ]),
          ]),
        ],
      ),
    ]);
  }
}
