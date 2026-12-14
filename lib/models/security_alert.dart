enum AlertSeverity { info, warning, critical }

class SecurityAlert {
  SecurityAlert({
    required this.title,
    required this.description,
    required this.createdAt,
    required this.severity,
    this.isRead = false,
    this.isSimulation = false,
  });

  final String title;
  final String description;
  final DateTime createdAt;
  final AlertSeverity severity;
  bool isRead;
  final bool isSimulation;
}
