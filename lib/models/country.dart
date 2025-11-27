class Country {
  final String name;
  final String capital;
  final String population;
  final String area;
  final String language;
  final String flagUrl;

  Country({
    required this.name,
    required this.capital,
    required this.population,
    required this.area,
    required this.language,
    required this.flagUrl,
  });

  // Factory method pour créer un Country depuis JSON
  factory Country.fromJson(Map<String, dynamic> json, String flagUrl) {
    return Country(
      name: json['nom'] ?? '',
      capital: json['capitale'] ?? '',
      population: json['population'] ?? '',
      area: json['superficie'] ?? '',
      language: json['langues'] ?? '',
      flagUrl: flagUrl,
    );
  }

  // Méthode pour convertir en Map (optionnel)
  Map<String, dynamic> toJson() {
    return {
      'nom': name,
      'capitale': capital,
      'population': population,
      'superficie': area,
      'langues': language,
      'flagUrl': flagUrl,
    };
  }
}