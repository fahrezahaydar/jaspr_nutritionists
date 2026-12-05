import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Avatar extends StatelessComponent {
  const Avatar(this.leading, {this.alt = '', super.key});
  final String leading;
  final String alt;
  @override
  Component build(BuildContext context) {
    return img(
      alt: alt,
      width: 128,
      height: 128,
      classes: 'size-40 rounded-md d:rounded-lg l:size-50  d:size-60',
      src: leading,
      loading: MediaLoading.lazy,
    );
  }
}
