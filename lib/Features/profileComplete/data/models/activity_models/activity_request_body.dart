class ActivityRequestBody {
  final String activity;
  final String goal;
  final String phone;

  ActivityRequestBody({
    required this.activity,
    required this.goal,
    required this.phone,
  });
  Map<String, dynamic> toJson() {
    return {'activity': activity, 'goal': goal, 'phone': phone};
  }
}
