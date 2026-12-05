import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

import '../../../data/model/content.dart';
import '../../../widgets/avatar.dart';
import '../../../widgets/navigation_panel.dart';

class TestimonialGrid extends StatefulComponent {
  const TestimonialGrid(this.children);
  final List<Component> children;
  @override
  State createState() => TestimonialGridState();
}

class TestimonialGridState extends State<TestimonialGrid> {
  int _index = 0;
  int _perPage = 3;
  StreamSubscription<web.Event>? _resizeSub;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _perPage = _perPageForWidth(web.window.innerWidth);
      _resizeSub = web.EventStreamProviders.resizeEvent
          .forTarget(web.window)
          .listen((_) => _handleResize());
    }
  }

  @override
  void dispose() {
    _resizeSub?.cancel();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    final totalItems = component.children.length;
    final totalPages = _totalPagesFor(_perPage, totalItems);
    final currentPage = totalPages == 0 ? 0 : (_index ~/ _perPage) + 1;
    final visibleItems = [
      for (var j = 0; j < _perPage && _index + j < totalItems; j++)
        component.children[_index + j],
    ];

    return div(
      classes:
          "flex flex-col items-start gap-30 self-stretch xl:gap-40 2xl:gap-50",
      [
        div(
          classes:
              'grid grid-cols-1 self-stretch md:grid-cols-2 gap-[20px] xl:grid-cols-3 2xl:gap-[30px]',
          visibleItems,
        ),
        NavigationPanel(
          leftClick: () {
            if (_index == 0) return;
            setState(() {
              _index = _index >= _perPage ? _index - _perPage : 0;
            });
          },
          rightClick: () {
            final lastStart = _lastPageStartFor(_perPage, totalItems);
            if (_index >= lastStart) return;
            setState(() {
              _index = _index + _perPage < totalItems
                  ? _index + _perPage
                  : lastStart;
            });
          },
          currentIndex: "$currentPage",
          totalItems: "$totalPages",
          classes: "self-stretch",
        ),
      ],
    );
  }

  int _perPageForWidth(int width) {
    if (width >= 1201) return 3;
    if (width >= 769) return 2;
    return 1;
  }

  int _totalPagesFor(int perPage, int totalItems) {
    if (totalItems == 0) return 0;
    return (totalItems + perPage - 1) ~/ perPage;
  }

  int _lastPageStartFor(int perPage, int totalItems) {
    final pages = _totalPagesFor(perPage, totalItems);
    return pages == 0 ? 0 : (pages - 1) * perPage;
  }

  void _handleResize() {
    final nextPerPage = _perPageForWidth(web.window.innerWidth);
    if (nextPerPage == _perPage) return;

    final totalItems = component.children.length;
    final currentPage = _index ~/ _perPage;
    final lastStart = _lastPageStartFor(nextPerPage, totalItems);

    setState(() {
      _perPage = nextPerPage;
      _index = (currentPage * nextPerPage).clamp(0, lastStart);
    });
  }
}

class TestimonialCard extends StatelessComponent {
  const TestimonialCard(this.data, {this.classes = ""});
  final TestimonialContent data;
  final String classes;
  @override
  Component build(BuildContext context) {
    return div(
      classes:
          'flex flex-col items-center justify-between self-stretch rounded-[10px] 2xl:rounded-xl bg-green-97 border border-green-90 $classes',
      [
        div(
          classes:
              "flex flex-col items-start gap-40 self-stretch 2xl:gap-50 p-24 md:p-30 2xl:p-40 border-b border-green-90",
          [
            img(
              alt: '',
              classes: "size-34 2xl:size-40",
              src: "images/svg/testi.svg",
            ),
            p(classes: "text-start self-stretch", [
              Component.text(data.testimonial),
            ]),
          ],
        ),
        div(
          classes:
              'flex px-24 lg:px-30 2xl:px-40 py-18 xl:py-20 2xl:py-30 items-center gap-10 2xl:gap-12 self-stretch bg-green-95',
          [
            Avatar(data.avatar, alt: data.name),
            p(classes: "max-md:text-[16px]", [Component.text(data.name)]),
          ],
        ),
      ],
    );
  }
}
