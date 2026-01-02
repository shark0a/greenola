class AcivityItemsModel {
  final String title;
  final String imageUrl;
  final String key;

  const AcivityItemsModel({
    required this.title,
    required this.imageUrl,
    required this.key,
  });
}

List<AcivityItemsModel> acivityGymOfenItemsList = const [
  AcivityItemsModel(
    title: 'Not much',
    imageUrl: 'assets/auth_assets/not_much.png',
    key: 'not_much',
  ),
  AcivityItemsModel(
    title: '1-3/week',
    imageUrl: 'assets/auth_assets/1_week.png',
    key: '1-3/week',
  ),
  AcivityItemsModel(
    title: '3-5/week',
    imageUrl: 'assets/auth_assets/3_week.png',
    key: '3-5/week',
  ),
  AcivityItemsModel(
    title: '6+/week',
    imageUrl: 'assets/auth_assets/6_week.png',
    key: '6+/week',
  ),
];
List<AcivityItemsModel> acivityGoalsItemsList = const [
  AcivityItemsModel(
    title: 'Lose weight',
    imageUrl: 'assets/auth_assets/loose_w.png',
    key: 'lose_weight',
  ),
  AcivityItemsModel(
    title: 'Gain muscle',
    imageUrl: 'assets/auth_assets/gain.png',
    key: 'gain_muscle',
  ),
  AcivityItemsModel(
    title: 'Stay fit',
    imageUrl: 'assets/auth_assets/stay_fit.png',
    key: 'stay_fit',
  ),
];
