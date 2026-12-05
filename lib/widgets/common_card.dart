import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/model/content.dart';

class CommonCard extends StatelessComponent {
  const CommonCard(this.data);
  final Content data;
  @override
  Component build(BuildContext context) {
    return div(
      classes:
          'flex flex-col p-24 t:p-30 l:px-50 l:py-40  gap-20 l:gap-24 border border-green-90 rounded-xl items-start grow bg-green-95',
      [
        div(classes: 'flex gap-10 l:gap-14 items-center self-stretch', [
          div(
            classes:
                'flex p-12 l:p-14 rounded-l-lg items-center text-start bg-green-70',
            [
              img(
                alt: '',
                classes: 'size-24 t:size-30 l:size-40',
                src: data.media!,
              ),
            ],
          ),
          h3(
            classes:
                'text-start text-[18px] l:text-[20px] d:text-[24px] font-semibold leading-[150%] text-gray-15',
            [Component.text(data.title)],
          ),
        ]),
        p(classes: 'text-start', [Component.text(data.subtitle)]),
      ],
    );
  }
}
