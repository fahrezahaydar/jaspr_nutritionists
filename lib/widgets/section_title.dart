import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/model/header.dart';

class SectionTitle extends StatelessComponent {
  const SectionTitle(this.header, {super.key});
  final Header header;

  @override
  Component build(BuildContext context) {
    return div(classes: 'title', [
      h2([Component.text(header.title)]),
      p(classes: 'text-gray-15', [Component.text(header.subtitle)]),
    ]);
  }
}
