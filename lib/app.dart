import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/footer.dart';
import 'components/header.dart';
import 'components/page_seo.dart';
import 'components/topbar.dart';
import 'constants/site.dart';
import 'data/model/blog.dart';
import 'pages/about/about.dart';
import 'pages/blog/blog.dart';
import 'pages/blog/blog_detail.dart';
import 'pages/contact-us/contact.dart';
import 'pages/home/home.dart';
import 'pages/not_found/not_found.dart';
import 'pages/pricing/pricing.dart';
import 'pages/pricing/pricing_data.dart';
import 'pages/process/process.dart';
import 'pages/team/team.dart';

// The main component of your application.
//
// By using the @client annotation this component will be automatically compiled to javascript and mounted
// on the client. Therefore:
// - this file and any imported file must be compilable for both server and client environments.
// - this component and any child components will be built once on the server during pre-rendering and then
//   again on the client during normal rendering.
@client
class App extends StatefulComponent {
  const App({super.key});

  @override
  State<App> createState() => AppState();
}

class AppState extends State<App> {
  @override
  Component build(BuildContext context) {
    return Component.fragment([
      a(
        href: '#main-content',
        classes:
            'sr-only focus:not-sr-only focus:absolute focus:left-4 focus:top-4 focus:z-[100] focus:rounded-md focus:bg-green-70 focus:px-4 focus:py-2 focus:font-semibold focus:text-gray-15',
        [Component.text('Skip to main content')],
      ),
      Router(
        routes: [
          ShellRoute(
            builder: (context, state, child) => Component.fragment([
              const TopBar(),
              const Header(),
              main_(id: 'main-content', [child]),
              Footer(),
            ]),
            routes: [
              Route(
                path: '/',
                title: 'Home | Nutritionist',
                builder: (context, state) => PageSeo(
                  title: 'Home | Nutritionist',
                  description: siteDescription,
                  path: '/',
                  child: const Home(),
                ),
              ),
              Route(
                path: '/about',
                title: 'About | Nutritionist',
                builder: (context, state) => PageSeo(
                  title: 'About | Nutritionist',
                  description:
                      'Learn how Nutritionist combines personalized coaching, certified nutritionists, and sustainable habits to help you reach your health goals.',
                  path: '/about',
                  child: const About(),
                ),
              ),
              Route(
                path: '/team',
                title: 'Team | Nutritionist',
                builder: (context, state) => PageSeo(
                  title: 'Team | Nutritionist',
                  description:
                      'Meet the Nutritionist team of certified nutritionists, dietitians, and wellness experts behind your personalized coaching.',
                  path: '/team',
                  child: const Team(),
                ),
              ),
              Route(
                path: '/process',
                title: 'Process | Nutritionist',
                builder: (context, state) => PageSeo(
                  title: 'Process | Nutritionist',
                  description:
                      'See the step-by-step Nutritionist process, from your first consultation to ongoing support and sustainable results.',
                  path: '/process',
                  child: const Process(),
                ),
              ),
              Route(
                path: '/pricing',
                title: 'Pricing | Nutritionist',
                builder: (context, state) => PageSeo(
                  title: 'Pricing | Nutritionist',
                  description:
                      "Compare Nutritionist's Basic, Premium, and Ultimate nutrition coaching plans, with monthly and yearly options.",
                  path: '/pricing',
                  child: const Pricing(),
                  structuredData: _pricingFaqSchema,
                ),
              ),
              Route(
                path: '/blog',
                title: 'Blog | Nutritionist',
                builder: (context, state) => PageSeo(
                  title: 'Blog | Nutritionist',
                  description:
                      'Explore nutrition, fitness, and wellness articles from the Nutritionist team.',
                  path: '/blog',
                  child: const Blog(),
                ),
              ),
              for (final article in Blog.listData)
                Route(
                  path: '/blog/${article.slug}',
                  title: '${article.title} | Nutritionist',
                  builder: (context, state) => PageSeo(
                    title: '${article.title} | Nutritionist',
                    description: article.subtitle,
                    path: '/blog/${article.slug}',
                    ogType: 'article',
                    imagePath: article.image,
                    structuredData: _articleSchema(article),
                    child: BlogDetail(article),
                  ),
                ),
              Route(
                path: '/contact-us',
                title: 'Contact Us | Nutritionist',
                builder: (context, state) => PageSeo(
                  title: 'Contact Us | Nutritionist',
                  description:
                      'Contact Nutritionist to ask a question or book your personalized nutrition consultation.',
                  path: '/contact-us',
                  child: const Contact(),
                ),
              ),
              Route(
                path: '/404',
                title: 'Page Not Found | Nutritionist',
                builder: (context, state) => PageSeo(
                  title: 'Page Not Found | Nutritionist',
                  description:
                      'The page you are looking for could not be found.',
                  path: '/404',
                  noindex: true,
                  child: const NotFound(),
                ),
              ),
              if (kIsWeb)
                Route(
                  path: '/:path(.*)',
                  title: 'Page Not Found | Nutritionist',
                  builder: (context, state) => PageSeo(
                    title: 'Page Not Found | Nutritionist',
                    description:
                        'The page you are looking for could not be found.',
                    path: '/404',
                    noindex: true,
                    child: const NotFound(),
                  ),
                ),
            ],
          ),
        ],
      ),
    ]);
  }
}

Object get _pricingFaqSchema => {
  '@context': 'https://schema.org',
  '@type': 'FAQPage',
  'mainEntity': PricingData.faqs
      .map(
        (faq) => {
          '@type': 'Question',
          'name': faq.question,
          'acceptedAnswer': {'@type': 'Answer', 'text': faq.answer},
        },
      )
      .toList(),
};

Object _articleSchema(BlogData article) => {
  '@context': 'https://schema.org',
  '@type': 'Article',
  'headline': article.title,
  'description': article.subtitle,
  'image': '$siteBaseUrl/${article.image}',
  'datePublished': article.publishedAt,
  'dateModified': article.publishedAt,
  'author': {'@type': 'Organization', 'name': article.author},
  'publisher': {
    '@type': 'Organization',
    'name': siteName,
    'logo': {'@type': 'ImageObject', 'url': '$siteBaseUrl/images/logo.svg'},
  },
  'mainEntityOfPage': {
    '@type': 'WebPage',
    '@id': '$siteBaseUrl/blog/${article.slug}',
  },
};
