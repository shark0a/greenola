class AcivityItemsModel {
  final String title;
  final String imageUrl;

  const AcivityItemsModel({required this.title, required this.imageUrl});
}

List<AcivityItemsModel> acivityGymOfenItemsList = const [
  AcivityItemsModel(
    title: 'Not much',
    imageUrl: 'assets/auth_assets/not_much.png',
  ),
  AcivityItemsModel(
    title: '1-3/week',
    imageUrl: 'assets/auth_assets/1_week.png',
  ),
  AcivityItemsModel(
    title: '3-5/week',
    imageUrl: 'assets/auth_assets/3_week.png',
  ),
  AcivityItemsModel(
    title: '6+/week',
    imageUrl: 'assets/auth_assets/6_week.png',
  ),
];
List<AcivityItemsModel> acivityGoalsItemsList = const [
  AcivityItemsModel(
    title: 'Lose weight',
    imageUrl: 'assets/auth_assets/loose_w.png',
  ),
  AcivityItemsModel(
    title: 'Gain muscle',
    imageUrl: 'assets/auth_assets/gain.png',
  ),
  AcivityItemsModel(
    title: 'Stay fit',
    imageUrl: 'assets/auth_assets/stay_fit.png',
  ),
];
