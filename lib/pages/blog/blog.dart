import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../../data/model/blog.dart';
import '../../data/model/export.dart';
import '../../data/raw/blog_content_raw.dart';
import '../../data/raw/blog_raw.dart';
import '../../utils/stylesheet.dart';
import '../../widgets/page_header.dart';
import '../../widgets/tab_menu.dart';

part "blog_card.dart";

class Blog extends StatefulComponent {
  const Blog({super.key});

  static Header get header => Header.fromMap(blogHeader);

  static List<BlogData> get listData => blogData.map((i) {
    final slug = i["slug"] ?? "";
    return BlogData.fromMap(
      i,
      sections: (blogContent[slug] ?? [])
          .map((section) => BlogSection.fromMap(section))
          .toList(),
    );
  }).toList();

  static BlogData? findBySlug(String slug) {
    for (final post in listData) {
      if (post.slug == slug) return post;
    }
    return null;
  }

  static List<String> get list => blogList;

  @override
  State<Blog> createState() => BlogState();
}

class BlogState extends State<Blog> {
  int selectedCategory = 0;

  @override
  Component build(BuildContext context) {
    final categories = Blog.list;
    final allPosts = Blog.listData;
    final posts = selectedCategory == 0
        ? allPosts
        : allPosts
              .where((blog) => blog.category == categories[selectedCategory])
              .toList();

    return div(classes: "page py-50 l:py-80 d:py-100", [
      div(classes: "flex flex-col self-stretch", [
        PageHeader(Blog.header),
        section([
          TabMenu(
            data: categories,
            selectedIndex: selectedCategory,
            onSelect: (index) => setState(() => selectedCategory = index),
          ),
        ]),
      ]),
      section(
        classes: "self-stretch ${Stylesheet.gap30}",
        attributes: {'role': 'tabpanel'},
        [
          div(
            classes:
                "grid grid-cols-1 rounded-[10px] d:rounded-xl border border-green-85 l:grid-cols-2  self-stretch ",
            [for (var i = 0; i < posts.length; i++) BlogCard(posts[i])],
          ),
        ],
      ),
    ]);
  }
}
