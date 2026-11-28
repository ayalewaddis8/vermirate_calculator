
class VermicompostCalculator {
  /// Calculates the vermicompost application rates.
  ///
  /// Nitrogen concentration must be on an oven-dry basis.
  static Map<String, double> calculate({
    required double freshGrossWeight,
    required double dryGrossWeight,
    required double emptyBagWeight,
    required double nitrogenPercentage,
    required double targetNitrogen,
    required double plotArea,
  }) {
    // 1. Calculate net sample weights (g)
    final freshNet = freshGrossWeight - emptyBagWeight;
    final dryNet = dryGrossWeight - emptyBagWeight;

    // 2. Validate input data
    if (freshNet <= 0 || dryNet <= 0) {
      throw ArgumentError('Sample weights must exceed bag weight.');
    }

    if (dryNet > freshNet) {
      throw ArgumentError(
        'Oven-dry sample weight cannot exceed fresh sample weight.',
      );
    }

    if (nitrogenPercentage <= 0 ||
        targetNitrogen <= 0 ||
        plotArea <= 0) {
      throw ArgumentError('Nitrogen, target N, and plot area must be positive.');
    }

    // 3. Calculate moisture and dry matter fractions
    final moisturePercentage =
        ((freshNet - dryNet) / freshNet) * 100;

    final dryMatterFraction = dryNet / freshNet;

    // 4. Calculate dry vermicompost requirement (kg/ha)
    final dryCompostKgHa =
        (targetNitrogen * 100) / nitrogenPercentage;

    // 5. Calculate fresh vermicompost requirement (kg/ha)
    final freshCompostKgHa =
        dryCompostKgHa / dryMatterFraction;

    // 6. Convert to tonnes per hectare
    final freshCompostTonHa =
        freshCompostKgHa / 1000;

    // 7. Calculate fresh vermicompost per plot (kg)
    final freshCompostPlotKg =
        freshCompostKgHa * plotArea / 10000;

    return {
      'freshNetWeight': freshNet,
      'dryNetWeight': dryNet,
      'moisturePercentage': moisturePercentage,
      'dryMatterPercentage': dryMatterFraction * 100,
      'dryCompostKgHa': dryCompostKgHa,
      'freshCompostKgHa': freshCompostKgHa,
      'freshCompostTonHa': freshCompostTonHa,
      'freshCompostPlotKg': freshCompostPlotKg,
    };
  }
}
