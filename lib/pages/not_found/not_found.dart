import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

class NotFound extends StatelessComponent {
  const NotFound({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page py-50 l:py-80 d:py-100', [
      section(classes: 'self-stretch', [
        div(
          classes:
              'flex relative overflow-clip flex-col items-center self-stretch border border-green-85 bg-green-95 p-30 l:p-80 d:p-100 gap-30 l:gap-50 rounded-[10px] d:rounded-xl',
          [
            img(
              alt: '',
              width: 1000,
              height: 507,
              attributes: {'decoding': 'async'},
              classes:
                  'absolute self-stretch w-420 l:w-650 d:w-750 left-[50%] -translate-x-1/2 -top-48 z-0',
              src: 'images/svg/plus_bg.webp',
            ),
            div(
              classes:
                  'flex p-14 z-1 d:p-20 items-center rounded-[10px] d:rounded-xl border-3 d:border-4 bg-linear-0 from-transparent to-green-70 border-white',
              [
                img(
                  alt: '',
                  classes: 'size-34 t-xl:size-40 d:size-50',
                  src: 'images/petals_primary.svg',
                ),
              ],
            ),
            h1(
              classes:
                  'text-center text-[72px] l:text-[88px] d:text-[110px] font-bold leading-none text-dark-green-40',
              [Component.text('Page Not Found')],
            ),
            p(
              classes:
                  'max-w-[640px] text-center text-[16px] l:text-[18px] font-medium text-gray-20',
              [
                Component.text(
                  'Let us get you back on track. Visit the homepage to continue exploring Nutritionist.',
                ),
              ],
            ),
            Link(
              classes: 'btn-primary text-center',
              to: '/',
              child: Component.text('Back to Home'),
            ),
          ],
        ),
      ]),
    ]);
  }
}
