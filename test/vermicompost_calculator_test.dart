
import 'package:flutter_test/flutter_test.dart';
import 'package:vermirate_calculator/services/vermicompost_calculator.dart';

void main() {
  group('Vermicompost Calculator Tests', () {

    test('Calculates correct vermicompost application rates', () {
      final result = VermicompostCalculator.calculate(
        freshGrossWeight: 250,
        dryGrossWeight: 230,
        emptyBagWeight: 0,
        nitrogenPercentage: 1.16,
        targetNitrogen: 92,
        plotArea: 9,
      );

      expect(result['moisturePercentage'], closeTo(8.0, 0.001));
      expect(result['dryMatterPercentage'], closeTo(92.0, 0.001));

      expect(result['dryCompostKgHa'], closeTo(7931.03448, 0.01));

      expect(result['freshCompostTonHa'], closeTo(8.62069, 0.001));

      expect(result['freshCompostPlotKg'], closeTo(7.75862, 0.001));
    });

    test('Rejects dry weight greater than fresh weight', () {
      expect(
        () => VermicompostCalculator.calculate(
          freshGrossWeight: 230,
          dryGrossWeight: 250,
          emptyBagWeight: 0,
          nitrogenPercentage: 1.16,
          targetNitrogen: 92,
          plotArea: 9,
        ),
        throwsArgumentError,
      );
    });

    test('Rejects zero nitrogen concentration', () {
      expect(
        () => VermicompostCalculator.calculate(
          freshGrossWeight: 250,
          dryGrossWeight: 230,
          emptyBagWeight: 0,
          nitrogenPercentage: 0,
          targetNitrogen: 92,
          plotArea: 9,
        ),
        throwsArgumentError,
      );
    });

  });
}
