import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../../data/model/blog.dart';
import 'blog.dart';

class BlogDetail extends StatelessComponent {
  const BlogDetail(this.article, {super.key});

  final BlogData article;

  @override
  Component build(BuildContext context) {
    final related = _relatedArticles(article);

    return div(classes: 'page py-50 l:py-80 d:py-100', [
      section(classes: 'self-stretch', [
        div(
          classes:
              'flex relative overflow-clip flex-col items-center self-stretch border border-green-85 bg-green-95 p-30 l:p-80 d:p-100 gap-20 l:gap-30 d:gap-40 rounded-t-[10px] d:rounded-t-xl',
          [
            img(
              alt: '',
              width: 1000,
              height: 507,
              attributes: {'decoding': 'async'},
              classes:
                  'absolute self-stretch w-420 l:w-650 d:w-750 left-[50%] -translate-x-1/2 -top-48 z-0',
              src: 'images/svg/plus_bg.webp',
            ),
            div(
              classes:
                  'flex p-14 z-1 d:p-20 items-center rounded-[10px] d:rounded-xl border-3 d:border-4 bg-linear-0 from-transparent to-green-70 border-white',
              [
                img(
                  alt: '',
                  classes: 'size-34 t-xl:size-40 d:size-50',
                  src: 'images/petals_primary.svg',
                ),
              ],
            ),
            div(classes: 'flex flex-col items-center gap-6', [
              span(
                classes:
                    'rounded-full bg-green-70 px-16 py-6 text-[13px] l:text-[14px] font-semibold text-dark-green-20',
                [Component.text(article.category)],
              ),
              p(
                classes:
                    'text-center text-[13px] l:text-[14px] font-medium text-gray-40',
                [
                  Component.text(
                    '${article.date}  •  ${article.readTime}  •  ${article.author}',
                  ),
                ],
              ),
            ]),
            h1(
              classes:
                  'text-center text-[28px] leading-[150%] l:text-[38px] d:text-[48px] text-gray-15',
              [Component.text(article.title)],
            ),
            p(classes: 'text-gray-20 text-center self-stretch', [
              Component.text(article.subtitle),
            ]),
          ],
        ),
      ]),
      section(classes: 'self-stretch', [
        div(classes: 'mx-auto flex w-full max-w-[1000px] flex-col items-center', [
          img(
            alt: article.title,
            width: 1060,
            height: 706,
            loading: MediaLoading.eager,
            attributes: {'fetchpriority': 'high', 'decoding': 'async'},
            classes:
                'aspect-2/1 w-full rounded-xl border border-green-85 bg-green-90 object-cover',
            src: article.image,
          ),
        ]),
      ]),
      section(classes: 'self-stretch', [
        div(
          classes:
              'mx-auto flex w-full max-w-[860px] flex-col gap-30 l:gap-40 self-center',
          [
            for (final section in article.sections) ...[
              h2(
                classes:
                    'text-start text-[24px] l:text-[28px] d:text-[32px] font-semibold leading-[140%] text-gray-15',
                [Component.text(section.heading)],
              ),
              for (final paragraph in section.paragraphs)
                p(
                  classes:
                      'text-start text-[16px] l:text-[18px] font-medium leading-[170%] text-gray-20',
                  [Component.text(paragraph)],
                ),
              if (section.bullets.isNotEmpty)
                ul(
                  classes:
                      'flex list-disc flex-col gap-8 pl-24 text-start text-[16px] l:text-[18px] font-medium leading-[170%] text-gray-20',
                  [
                    for (final bullet in section.bullets)
                      li([Component.text(bullet)]),
                  ],
                ),
            ],
          ],
        ),
      ]),
      section(classes: 'self-stretch', [
        div(
          classes:
              'flex flex-col items-center justify-between gap-20 border-t border-green-85 pt-30 t:flex-row',
          [
            Link(
              to: '/blog',
              classes: 'btn-primary text-center',
              child: Component.text('Back to Blog'),
            ),
            Link(
              to: '/contact-us',
              classes:
                  'btn-primary border border-green-85 bg-green-95 text-center',
              child: Component.text('Book a Consultation'),
            ),
          ],
        ),
      ]),
      section(classes: 'self-stretch', [
        div(classes: 'flex flex-col gap-20 l:gap-30', [
          h2(
            classes:
                'text-start text-[24px] l:text-[28px] d:text-[32px] font-semibold leading-[140%] text-gray-15',
            [Component.text('More from the blog')],
          ),
          div(classes: 'grid grid-cols-1 gap-20 t:grid-cols-3 d:gap-30', [
            for (final post in related) _RelatedArticleCard(post),
          ]),
        ]),
      ]),
    ]);
  }

  List<BlogData> _relatedArticles(BlogData article) {
    final posts = Blog.listData
        .where((post) => post.slug != article.slug)
        .toList();
    final sameCategory = posts
        .where((post) => post.category == article.category)
        .toList();
    final otherCategories = posts
        .where((post) => post.category != article.category)
        .toList();
    return [...sameCategory, ...otherCategories].take(3).toList();
  }
}

class _RelatedArticleCard extends StatelessComponent {
  const _RelatedArticleCard(this.article);

  final BlogData article;

  @override
  Component build(BuildContext context) {
    return Link(
      to: '/blog/${article.slug}',
      classes:
          'flex flex-col gap-12 rounded-xl border border-green-85 bg-green-95 p-20 l:p-24 no-underline',
      children: [
        p(
          classes:
              'text-start text-[12px] font-semibold uppercase tracking-wide text-dark-green-25',
          [Component.text(article.category)],
        ),
        h3(
          classes:
              'text-start text-[18px] l:text-[20px] font-semibold leading-[140%] text-gray-15',
          [Component.text(article.title)],
        ),
        p(classes: 'text-start text-[14px] font-medium text-gray-40', [
          Component.text(article.readTime),
        ]),
      ],
    );
  }
}
