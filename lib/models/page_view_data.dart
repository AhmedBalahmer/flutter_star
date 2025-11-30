class PageViewModel {
  final String title;
  final String description;

  PageViewModel({required this.title, required this.description});
}


final List<PageViewModel> pages = [
  PageViewModel(
    title: " اكتشف لأفضل. قرر الأصح",
    description: "تصفح تقيمات ومراجعات صادقة للمطاعم,الكافيهات,والمحلات التجارية لن تندم على اختيارك بعد اليوم!",
  ),
  PageViewModel(
    title: " صوتك يهمنا!",
    description: "شارك تجربتك بكل سهولة قيم اكتب مراجعه وساهم في مساعدة مجتمعك لاكتشاف جودة الأماكن.",
  ),
  PageViewModel(
    title: "انطلق الان!",
    description: "استخدم مرشحات البحث للوصول لأفضل الاماكن حسب التقييم والاكتشاف في مدينتك!",
  ),
];