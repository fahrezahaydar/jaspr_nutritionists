import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import 'package:universal_web/web.dart' as web;

import 'logo.dart';

const _routes = <({String label, String path})>[
  (label: 'Home', path: '/'),
  (label: 'About', path: '/about'),
  (label: 'Team', path: '/team'),
  (label: 'Process', path: '/process'),
  (label: 'Pricing', path: '/pricing'),
  (label: 'Blog', path: '/blog'),
];

class Header extends StatefulComponent {
  const Header({super.key});

  @override
  State<Header> createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  bool _open = false;
  String? _location;
  StreamSubscription<web.Event>? _resizeSub;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _resizeSub = web.EventStreamProviders.resizeEvent
          .forTarget(web.window)
          .listen((_) {
            if (web.window.innerWidth > 1024 && _open) {
              _setOpen(false);
            }
          });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final location = RouteState.of(context).location;
    if (_location != null && _location != location && _open) {
      _open = false;
      _unlockScroll();
    }
    _location = location;
  }

  @override
  void dispose() {
    _resizeSub?.cancel();
    _unlockScroll();
    super.dispose();
  }

  void _setOpen(bool value) {
    if (_open == value) return;
    setState(() => _open = value);
    if (kIsWeb) {
      web.document.body?.style.overflow = value ? 'hidden' : '';
    }
  }

  void _unlockScroll() {
    if (kIsWeb) {
      web.document.body?.style.overflow = '';
    }
  }

  @override
  Component build(BuildContext context) {
    final activePath = RouteState.of(context).location;
    return Component.fragment([
      header([
        Logo(),
        div(
          classes:
              'flex overflow-hidden justify-end items-center gap-[40px] max-lg:hidden',
          [
            nav(
              classes:
                  'flex overflow-hidden justify-end items-center gap-[26px]',
              attributes: {'aria-label': 'Main navigation'},
              [for (final route in _routes) _desktopLink(route, activePath)],
            ),
            Link(
              classes: 'btn-primary',
              to: '/contact-us',
              child: Component.text("Contact Us"),
            ),
          ],
        ),
        button(
          type: ButtonType.button,
          classes:
              'bg-transparent text-green-70 text-[34px] hidden font-icon max-lg:block border-0 p-0 cursor-pointer',
          attributes: {
            'aria-label': 'Open navigation menu',
            'aria-expanded': _open.toString(),
            'aria-controls': 'sidebar',
          },
          onClick: () => _setOpen(true),
          [Component.text('menu')],
        ),
      ]),
      div(
        id: 'sidebar',
        classes: _open ? 'active' : null,
        attributes: {'aria-hidden': (!_open).toString()},
        [
          div(
            classes: 'nav-bg',
            events: events(onClick: () => _setOpen(false)),
            [],
          ),
          div(classes: 'sidenav', [
            button(
              type: ButtonType.button,
              classes:
                  'font-icon text-green-70 text-[34px] self-start bg-transparent border-0 p-0 cursor-pointer',
              attributes: {'aria-label': 'Close navigation menu'},
              onClick: () => _setOpen(false),
              [Component.text('close')],
            ),
            div(classes: 'flex justify-center items-center', [Logo()]),
            nav(
              classes: 'flex flex-col items-center gap-[16px] self-center',
              attributes: {'aria-label': 'Mobile navigation'},
              [
                for (final route in _routes)
                  div(
                    classes: 'contents',
                    events: events(onClick: () => _setOpen(false)),
                    [_mobileLink(route, activePath)],
                  ),
              ],
            ),
            div(classes: 'flex justify-center items-center', [
              div(
                classes: 'contents',
                events: events(onClick: () => _setOpen(false)),
                [
                  Link(
                    classes: 'btn-primary',
                    to: '/contact-us',
                    child: Component.text("Contact Us"),
                  ),
                ],
              ),
            ]),
          ]),
        ],
      ),
    ]);
  }

  Component _desktopLink(
    ({String label, String path}) route,
    String activePath,
  ) {
    final active = _isActive(route.path, activePath);
    final classes =
        "${active ? 'text-green-90' : 'text-green-97'} text-[18px] font-semibold leading-[150%]";
    return _link(route, classes);
  }

  Component _mobileLink(
    ({String label, String path}) route,
    String activePath,
  ) {
    final active = _isActive(route.path, activePath);
    final classes =
        "${active ? 'text-green-90' : 'text-green-97'} text-[18px] font-semibold leading-[150%] self-center p-[10px] hover:bg-dark-green-25 hover:text-white rounded-[8px]";
    return _link(route, classes);
  }

  bool _isActive(String path, String activePath) {
    if (path == '/') return activePath == '/';
    return activePath == path || activePath.startsWith('$path/');
  }

  Component _link(({String label, String path}) route, String classes) {
    return Link(
      classes: classes,
      to: route.path,
      child: Component.text(route.label),
    );
  }
}
