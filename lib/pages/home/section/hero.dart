import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'package:jaspr_router/jaspr_router.dart';

class Hero extends StatelessComponent {
  const Hero({super.key});
  static const usr = [
    "images/avatars/women-1.webp",
    "images/avatars/women-2.webp",
    "images/avatars/women-3.webp",
  ];
  @override
  Component build(BuildContext context) {
    return div(
      classes:
          'hero flex max-xl:-space-y-28 pr-[162px] items-center gap-[50px] self-stretch max-2xl:pr-[66px] max-2xl:gap-[40px] max-xl:gap-0 max-xl:pr-[0px] max-xl:flex-col',
      [
        img(
          alt: 'Nutritionist coach supporting a client',
          width: 949,
          height: 832,
          loading: MediaLoading.eager,
          attributes: {'fetchpriority': 'high', 'decoding': 'async'},
          classes:
              'flex bg-green-70 bg-[url(/images/grid.webp)] object-cover w-full xl:w-[54%] rounded-b-[30px] xl:rounded-br-[40px] 2xl:rounded-br-[50px]',
          src: 'images/hero/home.webp',
        ),
        div(classes: 'flex flex-col max-xl:px-16 gap-30 xl:gap-50 self-center', [
          div(
            classes:
                'flex flex-col items-center xl:items-start gap-10 xl:gap-20 max-xl:order-2',
            [
              p(
                classes:
                    'border-b-4 border-green-70 text-dark-green-15 text-[18px] xl:text-[28px] xl:self-start xl:text-start',
                [Component.text('Transform Your ❤️ Health with')],
              ),
              h1(classes: "font-black max-xl:mb-6 xl:text-start", [
                Component.text('Personalized Nutrition Coaching'),
              ]),
              p(classes: "mb-14 xl:mb-20 xl:text-start", [
                Component.text(
                  'Welcome to Nutritionist, your partner in achieving optimal health through personalized nutrition coaching. Our certified nutritionists are here to guide you on your weight loss journey, providing customized plans and ongoing support. Start your transformation today and experience the power of personalized nutrition coaching.',
                ),
              ]),
              div(classes: 'flex items-center gap-20 xl:items-start', [
                Link(
                  to: '/pricing',
                  classes: 'btn-primary text-center',
                  child: Component.text('Get Started'),
                ),
                Link(
                  to: '/contact-us',
                  classes:
                      'btn-primary border border-green-85 bg-green-95 text-center',
                  child: Component.text('Book a Demo'),
                ),
              ]),
            ],
          ),
          div(classes: 'flex max-xl:flex-col gap-8 items-center max-xl:order-1', [
            div(
              classes:
                  'flex shrink -space-x-17 2xl:-space-x-20 px-8 2xl:px-10 py-6 2xl:py-8 border border-green-70 rounded-full bg-white ',
              [
                for (var i in usr)
                  img(
                    alt: '',
                    width: 128,
                    height: 128,
                    classes: 'size-40 2xl:size-50 rounded-full',
                    loading: MediaLoading.lazy,
                    src: i,
                  ),
              ],
            ),
            p(classes: 'text-[16px] xl:text-[20px]', [
              span(classes: "font-bold text-dark-green-25", [
                Component.text('430+ '),
              ]),
              span(classes: "font-bold text-dark-green-20", [
                Component.text('Happy Customers'),
              ]),
            ]),
          ]),
        ]),
      ],
    );
  }
}
