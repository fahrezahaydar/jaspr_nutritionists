import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../data/model/content.dart';
import '../../../widgets/list_tile.dart';

class BlogGrid extends StatefulComponent {
  const BlogGrid(this.children);
  final List<Component> children;
  @override
  State createState() => BlogGridState();
}

class BlogGridState extends State<BlogGrid> {
  int currentIndex = 0;

  @override
  Component build(BuildContext context) {
    int totalItems = component.children.length;

    return div(
      classes:
          "flex flex-col items-start gap-30 self-stretch xl:gap-40 2xl:gap-50",
      [
        div(
          classes:
              'grid grid-row-2 xl:grid-cols-2 gap-[20px] 2xl:gap-[30px] self-stretch',
          [
            component.children[currentIndex],
            component.children[currentIndex + 1],
          ],
        ),
        div(
          classes:
              "flex items-center justify-center gap-20 self-stretch 2xl:gap-30",
          [
            button(
              type: ButtonType.button,
              classes:
                  "flex font-icon leading-none p-10 2xl:p-12 2xl:rounded-[8px] rounded-[6px] border border-green-90 bg-green-95 text-gray-20 text-[28px] hover:bg-green-85",
              attributes: {'aria-label': 'Previous blog posts'},
              onClick: () {
                setState(() {
                  if (currentIndex > 1) {
                    currentIndex -= 2;
                  } else {
                    currentIndex = 0;
                  }
                });
              },
              [Component.text("chevron_left")],
            ),
            p(classes: "flex gap-4 font-light", [
              Component.text("${(currentIndex / 2).round() + 1}"),
              Component.text("/"),
              Component.text("${(totalItems / 2).round()}"),
            ]),
            button(
              type: ButtonType.button,
              classes:
                  "flex leading-none font-icon p-10 2xl:p-12 2xl:rounded-[8px] rounded-[6px] border border-green-90 text-gray-20 text-[28px] bg-green-95 hover:bg-green-85",
              attributes: {'aria-label': 'Next blog posts'},
              onClick: () {
                setState(() {
                  if (currentIndex + 2 < totalItems - 2) {
                    currentIndex += 2;
                  } else {
                    currentIndex = totalItems - 2;
                  }
                });
              },
              [Component.text("chevron_right")],
            ),
          ],
        ),
      ],
    );
  }
}

class BlogCard extends StatelessComponent {
  const BlogCard(this.data);
  final BlogContent data;

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          ' flex flex-col p-24 md:p-30 2xl:p-40 gap-20 2xl:gap-40 border border-green-85 rounded-[12px] items-start grow bg-green-95',
      [
        img(
          alt: data.title,
          classes: 'flex w-full rounded-[12px] self-stretch',
          src: data.media,
        ),
        div(
          classes:
              'flex flex-col items-start self-stretch gap-18 md:gap-20 2xl:gap-30',
          [
            div(
              classes:
                  'flex flex-col items-start self-stretch md:gap-2 2xl:gap-4',
              [
                p(classes: "text-start text-gray-20", [
                  Component.text(data.subtitle),
                ]),
                h3(
                  classes:
                      "text-start text-[20px] l:text-[22px] d:text-[26px] font-semibold leading-[150%] text-gray-15",
                  [Component.text(data.title)],
                ),
              ],
            ),
            p(classes: "text-start", [Component.text(data.body)]),
            ListTile(
              leading: data.avatar,
              title: data.person,
              subtitle: data.date,
            ),
          ],
        ),
      ],
    );
  }
}
