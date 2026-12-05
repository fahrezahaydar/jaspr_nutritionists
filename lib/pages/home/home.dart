import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'section/blog_widget.dart';
import 'section/feature_widget.dart';
import '../../widgets/section_title.dart';
import 'data/home_data.dart';
import 'section/hero.dart';
import 'section/pricing.dart';
import 'section/testimonial.dart';

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          "flex flex-col pb-50 lg:pb-60 2xl:pb-80 justify-center items-center gap-[150px] max-2xl:gap-[100px] max-md:gap-[50px]",
      [
        const Hero(),
        section([
          SectionTitle(HomeData.featureHeader),
          FeatureGrid(
            HomeData.featureContent.map((data) {
              return FeatureCard(data);
            }).toList(),
          ),
        ]),
        section([
          SectionTitle(HomeData.blog),
          BlogGrid(
            HomeData.blogContent.map((data) {
              return BlogCard(data);
            }).toList(),
          ),
        ]),
        section(classes: "self-stretch", [
          SectionTitle(HomeData.testimonial),
          TestimonialGrid(
            HomeData.testimonialContent.map((data) {
              return TestimonialCard(data);
            }).toList(),
          ),
        ]),
        section(id: 'pricing', classes: "self-stretch", [
          SectionTitle(HomeData.pricing),
          PricingGrid(
            HomeData.pricingContent.map((data) {
              return PricingCard(data);
            }).toList(),
          ),
        ]),
      ],
    );
  }
}
