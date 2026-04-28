class RequestStepModel {
  const RequestStepModel({
    required this.title,
    required this.status,
    this.date,
    this.responsible,
  });

  final String title;
  final String status;
  final DateTime? date;
  final String? responsible;
}
