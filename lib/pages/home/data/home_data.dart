import '../../../data/model/content.dart';
import '../../../data/model/header.dart';
import '../../../data/model/plan.dart';
import '../../../data/raw/home_raw.dart';

class HomeData {
  static Header featureHeader = Header.fromMap(featuresHeader);
  static Header blog = Header.fromMap(blogHeader);
  static Header testimonial = Header.fromMap(testimonialHeader);
  static Header pricing = Header.fromMap(pricingHeader);
  static List<Content> featureContent = Content.fromMap(featuresData);
  static List<BlogContent> blogContent = BlogContent.fromMap(blogData);
  static List<TestimonialContent> testimonialContent =
      TestimonialContent.fromMap(testimonialData);
  static List<Plan> pricingContent = pricingList
      .map((item) => Plan.fromMap(item))
      .toList();
}
