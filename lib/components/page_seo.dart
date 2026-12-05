import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/site.dart';

class PageSeo extends StatelessComponent {
  const PageSeo({
    required this.title,
    required this.description,
    required this.path,
    required this.child,
    this.ogType = 'website',
    this.imagePath,
    this.noindex = false,
    this.structuredData,
    super.key,
  });

  final String title;
  final String description;
  final String path;
  final Component child;
  final String ogType;
  final String? imagePath;
  final bool noindex;
  final Object? structuredData;

  @override
  Component build(BuildContext context) {
    final url = '$siteBaseUrl$path';
    final image = '$siteBaseUrl/${imagePath ?? 'images/hero/home.webp'}';

    return Component.fragment([
      Document.head(
        title: title,
        children: [
          meta(name: 'description', content: description),
          meta(
            name: 'robots',
            content: noindex ? 'noindex, nofollow' : 'index, follow',
          ),
          meta(name: 'theme-color', content: '#234338'),
          link(rel: 'canonical', href: url),
          meta(attributes: {'property': 'og:type', 'content': ogType}),
          meta(attributes: {'property': 'og:title', 'content': title}),
          meta(
            attributes: {'property': 'og:description', 'content': description},
          ),
          meta(attributes: {'property': 'og:url', 'content': url}),
          meta(attributes: {'property': 'og:image', 'content': image}),
          meta(attributes: {'property': 'og:site_name', 'content': siteName}),
          meta(name: 'twitter:card', content: 'summary_large_image'),
          meta(name: 'twitter:title', content: title),
          meta(name: 'twitter:description', content: description),
          meta(name: 'twitter:image', content: image),
          if (structuredData != null)
            script(
              attributes: {'type': 'application/ld+json'},
              content: jsonEncode(structuredData),
            ),
        ],
      ),
      child,
    ]);
  }
}
