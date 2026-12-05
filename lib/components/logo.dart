import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Logo extends StatelessComponent {
  @override
  Component build(BuildContext context) {
    return img(
      alt: 'Nutritionist',
      classes: 'h-[45px] max-2xl:h-[34px] max-md:h-[30px]',
      src: 'images/logo.svg',
    );
  }
}
