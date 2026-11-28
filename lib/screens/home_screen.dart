
import 'package:material_ui/material_ui.dart';
import '../services/vermicompost_calculator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  final _freshWeightController = TextEditingController();
  final _dryWeightController = TextEditingController();
  final _bagWeightController = TextEditingController(text: '0');
  final _nitrogenController = TextEditingController();
  final _targetNController = TextEditingController();
  final _plotAreaController = TextEditingController();

  Map<String, double>? results;
  String? errorMessage;

  @override
  void dispose() {
    _freshWeightController.dispose();
    _dryWeightController.dispose();
    _bagWeightController.dispose();
    _nitrogenController.dispose();
    _targetNController.dispose();
    _plotAreaController.dispose();
    super.dispose();
  }

  void calculateRate() {
    if (!_formKey.currentState!.validate()) return;

    try {
      final result = VermicompostCalculator.calculate(
        freshGrossWeight: double.parse(_freshWeightController.text),
        dryGrossWeight: double.parse(_dryWeightController.text),
        emptyBagWeight: double.parse(_bagWeightController.text),
        nitrogenPercentage: double.parse(_nitrogenController.text),
        targetNitrogen: double.parse(_targetNController.text),
        plotArea: double.parse(_plotAreaController.text),
      );

      setState(() {
        results = result;
        errorMessage = null;
      });
    } catch (e) {
      setState(() {
        results = null;
        errorMessage = e.toString().replaceFirst('Invalid argument(s): ', '');
      });
    }
  }

  void resetForm() {
    _formKey.currentState?.reset();

    _freshWeightController.clear();
    _dryWeightController.clear();
    _bagWeightController.text = '0';
    _nitrogenController.clear();
    _targetNController.clear();
    _plotAreaController.clear();

    setState(() {
      results = null;
      errorMessage = null;
    });
  }

  Widget numberField(
    String label,
    TextEditingController controller,
    String unit,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          suffixText: unit,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $label';
          }

          final number = double.tryParse(value);

          if (number == null || !number.isFinite) {
            return 'Enter a valid number';
          }

          if (number < 0) {
            return 'Value cannot be negative';
          }

          return null;
        },
      ),
    );
  }

  Widget resultCard(String label, String value, String unit) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 8),
            Text(
              '$value $unit',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VermiRate Calculator'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Vermicompost Application Rate',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter sample weights, nitrogen concentration, '
                'target nitrogen rate, and plot area.',
              ),
              const SizedBox(height: 20),

              const Text(
                '1. Sample Weight Measurements',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              numberField(
                'Fresh sample + bag weight',
                _freshWeightController,
                'g',
              ),
              numberField(
                'Oven-dry sample + bag weight',
                _dryWeightController,
                'g',
              ),
              numberField(
                'Empty bag weight',
                _bagWeightController,
                'g',
              ),

              const SizedBox(height: 8),
              const Text(
                '2. Nitrogen and Application Information',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              numberField(
                'Nitrogen concentration (dry basis)',
                _nitrogenController,
                '%',
              ),
              numberField(
                'Target nitrogen application',
                _targetNController,
                'kg N/ha',
              ),
              numberField(
                'Plot area',
                _plotAreaController,
                'm²',
              ),

              const SizedBox(height: 12),

              ElevatedButton.icon(
                onPressed: calculateRate,
                icon: const Icon(Icons.calculate),
                label: const Text('Calculate Application Rate'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),

              const SizedBox(height: 10),

              OutlinedButton.icon(
                onPressed: resetForm,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
              ),

              if (errorMessage != null) ...[
                const SizedBox(height: 16),
                Text(
                  errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ],

              if (results != null) ...[
                const SizedBox(height: 24),
                const Text(
                  '3. Calculation Results',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),

                resultCard(
                  'Fresh vermicompost per plot',
                  results!['freshCompostPlotKg']!.toStringAsFixed(2),
                  'kg/plot',
                ),
                resultCard(
                  'Fresh vermicompost per hectare',
                  results!['freshCompostTonHa']!.toStringAsFixed(2),
                  'tonnes/ha',
                ),
                resultCard(
                  'Moisture content',
                  results!['moisturePercentage']!.toStringAsFixed(2),
                  '%',
                ),
                resultCard(
                  'Dry matter content',
                  results!['dryMatterPercentage']!.toStringAsFixed(2),
                  '%',
                ),

                const SizedBox(height: 12),
                const Text(
                  'Scientific note: Nitrogen concentration is assumed '
                  'to be on an oven-dry basis. The calculation uses '
                  'total nitrogen and does not account for nitrogen '
                  'mineralization or availability.',
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
