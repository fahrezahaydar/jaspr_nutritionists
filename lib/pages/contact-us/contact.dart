import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../data/model/export.dart';
import '../../data/raw/contact_raw.dart';
import '../../widgets/cta.dart';
import '../../widgets/page_header.dart';
import 'components/contact_form_section.dart';

class Contact extends StatelessComponent {
  const Contact({super.key});
  static Header get header => Header.fromMap(contactHeader);

  static Header get cta => Header.fromMap(contactCTA);

  @override
  Component build(BuildContext context) {
    var contactInfo = [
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
    return div(classes: "page py-50 l:py-80 d:py-100", [
      div(classes: "flex flex-col self-stretch", [
        PageHeader(header),
        section(classes: "self-stretch", [
          div(
            classes:
                "flex flex-col items-start self-stretch px-30 py-20 gap-20 rounded-b-xl bg-dark-green-15 t:flex-row l:px-80 l:gap-30 l:py-50 d:px-100 d:gap-40",
            [
              for (var i in contactInfo)
                a(
                  href: i.href,
                  classes:
                      "flex flex-col items-center self-stretch p-20 gap-14 rounded-md bg-dark-green-20 border border-dark-green-25 t:flex-1 l:p-24 l:gap-16 d:p-30 d:gap-20 no-underline",
                  [
                    div(
                      classes:
                          'font-icon text-green-70 text-[26px] d:text-[34px]',
                      attributes: {'aria-hidden': 'true'},
                      [Component.text(i.icon)],
                    ),
                    p(classes: "text-white", [Component.text(i.label)]),
                  ],
                ),
            ],
          ),
        ]),
        const ContactFormSection(),
      ]),
      CTA(cta, buttonText: "Join us Now"),
    ]);
  }
}
