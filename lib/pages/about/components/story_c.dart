part of '../about.dart';

class StoryGrid extends StatelessComponent {
  const StoryGrid(this.children, {super.key});
  final List<Component> children;

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          "flex flex-col items-start self-stretch rounded-xl border border-green-90 overflow-clip",
      children,
    );
  }
}

class StoryWidget extends StatelessComponent {
  const StoryWidget(this.i, this.data, {super.key});
  final Story data;
  final int i;

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          "flex flex-col items-start self-stretch lg:flex-row-reverse lg:odd:flex-row lg:even:**:text-end",
      [
        img(
          alt: data.title,
          width: 789,
          height: 530,
          loading: MediaLoading.lazy,
          attributes: {'decoding': 'async'},
          classes:
              "self-stretch w-full lg:w-[calc(50%-6px)] object-cover border-green-70",
          src: "images/png/${data.image}.webp",
        ),
        div(
          classes:
              "self-stretch h-12 w-full bg-green-70 lg:w-12 lg:h-auto 2xl:w-18",
          [],
        ),
        div(
          classes:
              "flex flex-col  items-start lg:w-[calc(50%-6px)] self-stretch justify-center p-30 xl:p-60 2xl:p-80 gap-20 xl:gap-30 2xl:gap-40 ",
          [
            span(
              classes:
                  " text-start py-8 border-b-3 border-green-70 self-stretch font-sans font-semibold leading-none text-dark-green-15 text-xl xl:text-2xl 2xl:text-[28px] items-start ",
              [text(data.title)],
            ),
            p(classes: "text-start self-stretch text-gray-20 ", [
              text(data.text),
            ]),
            p(classes: "text-start self-stretch text-gray-20 font-semibold ", [
              text(data.date),
            ]),
          ],
        ),
      ],
    );
  }
}
