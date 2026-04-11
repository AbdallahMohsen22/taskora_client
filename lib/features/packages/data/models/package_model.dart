class PackageModel {
  const PackageModel({
    required this.title,
    required this.oldPrice,
    required this.newPrice,
    required this.description,
    required this.extraNote,
  });
  final String title;
  final double oldPrice;
  final double newPrice;
  final String description;
  final String extraNote;
}

final List<PackageModel> dummyPackages = [];
