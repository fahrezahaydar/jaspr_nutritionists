import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import 'package:universal_web/web.dart' as web;

import '../constants/profile.dart';
import 'logo.dart';

class Footer extends StatelessComponent {
  static const contactInfo = [
    (
      label: 'hello@squareup.com',
      icon: 'mail',
      href: 'mailto:hello@squareup.com',
    ),
    (label: '+91 91813 23 2309', icon: 'call', href: 'tel:+9191813232309'),
    (
      label: 'Somewhere in the World',
      icon: 'location_on',
      href: 'https://maps.google.com/?q=Somewhere+in+the+World',
    ),
  ];

  @override
  Component build(BuildContext context) {
    return footer([
      div(
        classes:
            'flex justify-between self-stretch max-t-xl:flex-col max-t-xl:gap-30',
        [
          div(
            classes:
                'flex content-center justify-between self-stretch items-center ',
            [Logo(), _buildScrollToTop(moreClasses: "t-xl:hidden")],
          ),
          _NavContainer(),
          _buildScrollToTop(moreClasses: "max-t-xl:hidden"),
        ],
      ),
      div(classes: ' footer-container', [
        div(classes: 'contact-section', [
          for (var button in contactInfo)
            _buildContactButton(button.label, button.icon, button.href),
        ]),
        p(
          classes:
              "text-gray-95 text-[14px] l:text-[16px] font-normal leading-[150%]",
          [
            Component.text(
              '© ${DateTime.now().year} Nutritionist. All rights reserved.  ·  Built by $portfolioOwner',
            ),
          ],
        ),
      ]),
    ]);
  }

  // Helper method to create contact buttons
  Component _buildContactButton(String label, String icon, String href) {
    return a(classes: 'contact-button no-underline', href: href, [
      div(
        classes: 'font-icon text-green-70 text-[20px] t-xl:text-[24px]',
        attributes: {'aria-hidden': 'true'},
        [Component.text(icon)],
      ),
      Component.text(label),
    ]);
  }

  // Extract the scroll-to-top component logic
  Component _buildScrollToTop({String? moreClasses}) {
    return button(
      type: ButtonType.button,
      classes:
          'flex items-center gap-6 t-xl:gap-20 bg-transparent border-0 p-0 text-left cursor-pointer $moreClasses',
      attributes: {'aria-label': 'Go to top'},
      onClick: () {
        web.document.body?.scrollTop = 0;
        web.document.documentElement?.scrollTop = 0;
      },
      [
        p(classes: "inline text-white", [Component.text('Go to Top')]),
        span(
          classes:
              'leading-none font-icon p-[14px] bg-dark-green-20 text-white text-[24px] rounded-[50%] d:text-[34px]',
          attributes: {'aria-hidden': 'true'},
          [Component.text('arrow_upward')],
        ),
      ],
    );
  }
}

class _NavContainer extends StatelessComponent {
  @override
  Component build(BuildContext context) {
    return nav(
      classes:
          'flex items-center gap-16 d:gap-26 max-t:flex-wrap max-t:justify-start max-t:pr-[66px]',
      attributes: {'aria-label': 'Footer navigation'},
      [
        for (var route in [
          (label: 'Home', path: '/'),
          (label: 'About', path: '/about'),
          (label: 'Team', path: '/team'),
          (label: 'Process', path: '/process'),
          (label: 'Pricing', path: '/pricing'),
          (label: 'Blog', path: '/blog'),
          (label: 'Contact Us', path: '/contact-us'),
        ])
          _navLink(route),
      ],
    );
  }

  Component _navLink(({String label, String path}) route) {
    const classes =
        'text-white text-[14px] font-medium no-underline leading-[150%] l:text-[18px]';
    return Link(
      classes: classes,
      to: route.path,
      child: Component.text(route.label),
    );
  }
}
