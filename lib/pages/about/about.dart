import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../data/model/about_detail.dart';
import '../../data/model/content.dart';
import '../../data/model/header.dart';
import '../../data/model/story.dart';
import '../../data/raw/about_raw.dart';
import '../../widgets/cta.dart';
import '../../widgets/section_title.dart';
import '../home/section/feature_widget.dart';

part 'components/story_c.dart';

class About extends StatelessComponent {
  const About({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          "flex flex-col justify-center py-50 md:py-80 2xl:py-100 items-center gap-[150px] max-2xl:gap-[100px] max-md:gap-[50px]",
      [
        section(classes: "self-stretch", [
          img(
            alt: 'Nutritionist team supporting a client',
            width: 1597,
            height: 520,
            loading: MediaLoading.lazy,
            attributes: {'decoding': 'async'},
            classes: "w-full ",
            src: "images/hero/about.webp",
          ),
        ]),
        section([
          div(
            classes:
                "flex flex-col p-30 lg:p-80 2xl:p-100 items-center g-20 lg:g-40 2xl:g-50 rounded-[10px] 2xl:rounded-xl border border-green-85 bg-green-95",
            [
              h1(
                classes:
                    "self-stretch text-[28px] leading-[150%] l:text-[38px] d:text-[48px] text-gray-15",
                [Component.text(AboutData.details.title)],
              ),
              p(classes: "self-stretch text-gray-20 flex flex-col", [
                for (var t in AboutData.details.paragraph) Component.text(t),
              ]),
            ],
          ),
        ]),
        section([
          SectionTitle(AboutData.storyHeader),
          StoryGrid(
            AboutData.stories.indexed.map((entry) {
              final i = entry.$1;
              final data = entry.$2;
              return StoryWidget(i, data);
            }).toList(),
          ),
        ]),
        section([
          SectionTitle(AboutData.achivHeader),
          FeatureGrid(
            AboutData.achievementContent.map((data) {
              return FeatureCard(data);
            }).toList(),
          ),
        ]),
        CTA(AboutData.aboutCta, buttonText: "Book a Demo"),
      ],
    );
  }
}

class AboutData {
  static AboutDetails details = AboutDetails.fromMap(aboutHero);
  static Header storyHeader = Header.fromMap(story);
  static Header achivHeader = Header.fromMap(achievement);
  static Header aboutCta = Header.fromMap(cta);
  static List<Story> stories = storyData
      .map((data) => Story.fromMap(data))
      .toList();
  static List<Content> achievementContent = Content.fromMap(achievementData);
}
