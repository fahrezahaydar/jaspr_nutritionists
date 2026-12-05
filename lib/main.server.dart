// The entrypoint for the **server** environment.
//
// The [main] method will only be executed on the server during pre-rendering.
// To run code on the client, use the @client annotation.

import 'dart:convert';

// Server-specific jaspr import.
import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

// Imports the [App] component.
import 'app.dart';
import 'constants/site.dart';

// This file is generated automatically by Jaspr, do not remove or edit.
import 'main.server.options.dart';

void main() {
  // Initializes the server environment with the generated default options.
  Jaspr.initializeApp(options: defaultServerOptions);

  // Starts the app.
  //
  // [Document] renders the root document structure (<html>, <head> and <body>)
  // with the provided parameters and components.
  runApp(
    Document(
      title: siteName,
      lang: 'en',
      base: siteBasePath,
      meta: {
        'description': siteDescription,
        'theme-color': '#234338',
        'author': siteName,
      },
      styles: [
        // Special import rule to include to another css file.
        //css.import('https://fonts.googleapis.com/css?family=Urbanist'),
        // Each style rule takes a valid css selector and a set of styles.
        // Styles are defined using type-safe css bindings and can be freely chained and nested.
        css('html, body').styles(
          width: 100.percent,
          minHeight: 100.vh,
          padding: Padding.zero,
          margin: Margin.zero,
        ),
        // Keep the layout at a maximum width of 1920px and center it on wider screens.
        css('body').styles(
          maxWidth: 1920.px,
          margin: Margin.symmetric(horizontal: Unit.auto),
        ),
      ],
      head: [
        link(rel: 'icon', type: 'image/svg+xml', href: 'favicon.svg'),
        link(rel: 'icon', href: 'favicon.ico'),
        link(rel: 'apple-touch-icon', href: 'icons/Icon-192.png'),
        link(rel: 'manifest', href: 'manifest.json'),
        link(
          rel: 'preload',
          href: 'fonts/urbanist-latin.woff2',
          as: 'font',
          attributes: {'type': 'font/woff2', 'crossorigin': ''},
        ),
        link(
          rel: 'preload',
          href: 'fonts/material-icons.woff2',
          as: 'font',
          attributes: {'type': 'font/woff2', 'crossorigin': ''},
        ),
        link(href: 'styles.css', rel: 'stylesheet'),
        link(href: 'css/component.css', rel: 'stylesheet'),
        link(href: 'css/widget.css', rel: 'stylesheet'),
        link(href: 'css/typography.css', rel: 'stylesheet'),
        script(
          attributes: {'type': 'application/ld+json'},
          content: jsonEncode({
            '@context': 'https://schema.org',
            '@type': 'Organization',
            'name': siteName,
            'url': siteBaseUrl,
            'logo': '$siteBaseUrl/images/logo.svg',
            'description': siteDescription,
          }),
        ),
      ],
      body: App(),
    ),
  );
}
