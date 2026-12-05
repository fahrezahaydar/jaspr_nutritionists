import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../data/model/content.dart';

class FeatureGrid extends StatelessComponent {
  const FeatureGrid(this.children);
  final List<Component> children;
  @override
  Component build(BuildContext context) {
    return div(
      classes: 'grid grid-cols-none gap-[20px] 2xl:gap-[30px] xl:grid-cols-2',
      children,
    );
  }
}

class FeatureCard extends StatelessComponent {
  const FeatureCard(this.data);
  final Content data;
  @override
  Component build(BuildContext context) {
    return div(
      classes:
          'flex flex-col p-24 md:p-30 2xl:px-50 2xl:py-40  gap-20 2xl:gap-24 border border-green-90 rounded-[12px] items-start grow bg-green-95',
      [
        div(classes: 'flex gap-10 2xl:gap-14 items-center self-stretch', [
          div(
            classes:
                'flex p-12 2xl:p-14 rounded-[8px] items-center text-start bg-green-70',
            [
              img(
                alt: '',
                classes: 'size-24 md:size-30 2xl:size-40',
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
