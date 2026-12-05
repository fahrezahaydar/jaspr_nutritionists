import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

class TopBar extends StatelessComponent {
  const TopBar({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'top-banner', [
      img(
        alt: '',
        classes:
            'hidden absolute left-[-50px] bottom-[25px] h-[72px]  max-lg:block',
        src: 'images/abstract-left.svg',
      ),
      img(
        alt: '',
        classes:
            'hidden absolute right-[-50px] bottom-[25px] h-[72px] max-lg:block',
        src: 'images/abstract-right.svg',
      ),
      Link(
        to: '/contact-us',
        classes: 'banner-container no-underline',
        children: [
          img(
            alt: '',
            classes: 'absolute left-[40px] h-[100px] max-lg:hidden',
            src: 'images/abstract-left.svg',
          ),
          img(
            alt: '',
            classes: ' absolute right-[40px] h-[100px] max-lg:hidden',
            src: 'images/abstract-right.svg',
          ),
          img(
            alt: '',
            classes: 'h-[24px] max-md:h-[20px]',
            src: 'images/cricket-ball.svg',
          ),
          p(classes: 'text-white', [
            Component.text('Join Our Personalized Nutrition Demo For Free'),
          ]),
          div(
            classes: 'font-icon text-white text-[24px] max-md:text-[20px]',
            attributes: {'aria-hidden': 'true'},
            [Component.text('arrow_forward')],
          ),
        ],
      ),
    ]);
  }
}
