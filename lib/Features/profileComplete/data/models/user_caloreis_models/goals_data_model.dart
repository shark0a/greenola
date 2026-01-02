class GoalsDataModel {
  final String title;
  final String subTitle;
  final String image;

  const GoalsDataModel({
    required this.title,
    required this.subTitle,
    required this.image,
  });
}

GoalsDataModel goalMapper(String goal) {
  switch (goal) {
    case 'gain_muscle':
      return const GoalsDataModel(
        title: 'Goal Type',
        subTitle: 'Muscle Gain',
        image: 'assets/auth_assets/gain.png',
      );
    case 'stay_fit':
      return const GoalsDataModel(
        title: 'Goal Type',
        subTitle: 'Stay Fit',
        image: 'assets/auth_assets/stay_fit.png',
      );
    default:
      return const GoalsDataModel(
        title: 'Goal Type',
        subTitle: 'Lose Weight',
        image: 'assets/auth_assets/loose_w.png',
      );
  }
}
