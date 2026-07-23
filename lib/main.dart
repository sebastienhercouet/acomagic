import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const AcomagicApp());
}

class AcomagicApp extends StatelessWidget {
  const AcomagicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ACOMAGIC',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF005B97),
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F4F5),
      ),
      home: const CalculatorScreen(),
    );
  }
}

enum AcomagicConfiguration {
  oneLeafCentered,
  twoLeavesCentered,
  oneLeafOffset,
  twoLeavesOffset,
}

extension AcomagicConfigurationExtension on AcomagicConfiguration {
  String get label {
    switch (this) {
      case AcomagicConfiguration.oneLeafCentered:
        return '1 vantail axé';
      case AcomagicConfiguration.twoLeavesCentered:
        return '2 vantaux axés';
      case AcomagicConfiguration.oneLeafOffset:
        return '1 vantail désaxé';
      case AcomagicConfiguration.twoLeavesOffset:
        return '2 vantaux désaxés';
    }
  }

  int get leafCount {
    switch (this) {
      case AcomagicConfiguration.oneLeafCentered:
      case AcomagicConfiguration.oneLeafOffset:
        return 1;
      case AcomagicConfiguration.twoLeavesCentered:
      case AcomagicConfiguration.twoLeavesOffset:
        return 2;
    }
  }
}

class AcomagicResult {
  const AcomagicResult({
    required this.leafCount,
    required this.totalPanels,
    required this.panelsPerLeaf,
    required this.standardPanelCount,
    required this.startPanelCount,
    required this.standardPanelWidth,
    required this.startPanelWidth,
    required this.storageDepth,
  });

  final int leafCount;
  final int totalPanels;
  final int panelsPerLeaf;
  final int standardPanelCount;
  final int startPanelCount;
  final int standardPanelWidth;
  final int startPanelWidth;
  final int storageDepth;
}

class AcomagicCalculator {
  static const double maximumPanelWidth = 1000;
  static const double panelStorageThickness = 85;
  static const double storageUprightWidth = 60;
  static const double storageMargin = 1.05;

  static const double endUprightsWidth = 120;
  static const double intermediateUprightWidth = 7;
  static const double offsetDifference = 118;
  static const double centeredMiddleWidth = 95;

  static AcomagicResult? calculate({
    required double totalLength,
    required AcomagicConfiguration configuration,
  }) {
    if (totalLength <= 0) {
      return null;
    }

    switch (configuration) {
      case AcomagicConfiguration.oneLeafCentered:
        return _calculateOneLeafCentered(totalLength);
      case AcomagicConfiguration.twoLeavesCentered:
        return _calculateTwoLeavesCentered(totalLength);
      case AcomagicConfiguration.oneLeafOffset:
        return _calculateOneLeafOffset(totalLength);
      case AcomagicConfiguration.twoLeavesOffset:
        return _calculateTwoLeavesOffset(totalLength);
    }
  }

  static AcomagicResult _calculateOneLeafCentered(
    double totalLength,
  ) {
    var totalPanels = 2;

    while (true) {
      const startPanelCount = 1;
      final standardPanelCount = totalPanels - startPanelCount;
      final intermediateUprightCount = totalPanels + 1;

      final calculatedStartWidth =
          (totalLength -
              endUprightsWidth -
              (intermediateUprightCount * intermediateUprightWidth) -
              (standardPanelCount * centeredMiddleWidth)) /
          (startPanelCount + (standardPanelCount * 2));

      final startPanelWidth = calculatedStartWidth.round();
      final standardPanelWidth =
          (startPanelWidth * 2) + centeredMiddleWidth.toInt();

      if (standardPanelWidth <= maximumPanelWidth) {
        return _createResult(
          leafCount: 1,
          totalPanels: totalPanels,
          standardPanelCount: standardPanelCount,
          startPanelCount: startPanelCount,
          standardPanelWidth: standardPanelWidth,
          startPanelWidth: startPanelWidth,
        );
      }

      totalPanels++;
    }
  }

  static AcomagicResult _calculateTwoLeavesCentered(
    double totalLength,
  ) {
    var totalPanels = 4;

    while (true) {
      const startPanelCount = 2;
      final standardPanelCount = totalPanels - startPanelCount;
      final intermediateUprightCount = totalPanels + 1;

      final calculatedStartWidth =
          (totalLength -
              endUprightsWidth -
              (intermediateUprightCount * intermediateUprightWidth) -
              (standardPanelCount * centeredMiddleWidth)) /
          (startPanelCount + (standardPanelCount * 2));

      final startPanelWidth = calculatedStartWidth.round();
      final standardPanelWidth =
          (startPanelWidth * 2) + centeredMiddleWidth.toInt();

      if (standardPanelWidth <= maximumPanelWidth) {
        return _createResult(
          leafCount: 2,
          totalPanels: totalPanels,
          standardPanelCount: standardPanelCount,
          startPanelCount: startPanelCount,
          standardPanelWidth: standardPanelWidth,
          startPanelWidth: startPanelWidth,
        );
      }

      totalPanels += 2;
    }
  }

  static AcomagicResult _calculateOneLeafOffset(
    double totalLength,
  ) {
    var totalPanels = 3;

    while (true) {
      const startPanelCount = 1;
      final standardPanelCount = totalPanels - startPanelCount;
      final intermediateUprightCount = totalPanels + 1;

      final calculatedStandardWidth =
          (totalLength -
              endUprightsWidth -
              (intermediateUprightCount * intermediateUprightWidth) +
              (startPanelCount * offsetDifference)) /
          totalPanels;

      final standardPanelWidth = calculatedStandardWidth.round();
      final startPanelWidth =
          standardPanelWidth - offsetDifference.toInt();

      if (standardPanelWidth <= maximumPanelWidth) {
        return _createResult(
          leafCount: 1,
          totalPanels: totalPanels,
          standardPanelCount: standardPanelCount,
          startPanelCount: startPanelCount,
          standardPanelWidth: standardPanelWidth,
          startPanelWidth: startPanelWidth,
        );
      }

      totalPanels += 2;
    }
  }

  static AcomagicResult _calculateTwoLeavesOffset(
    double totalLength,
  ) {
    var totalPanels = 6;

    while (true) {
      const startPanelCount = 2;
      final standardPanelCount = totalPanels - startPanelCount;
      final intermediateUprightCount = totalPanels + 1;

      final calculatedStandardWidth =
          (totalLength -
              endUprightsWidth -
              (intermediateUprightCount * intermediateUprightWidth) +
              (startPanelCount * offsetDifference)) /
          totalPanels;

      final standardPanelWidth = calculatedStandardWidth.round();
      final startPanelWidth =
          standardPanelWidth - offsetDifference.toInt();

      if (standardPanelWidth <= maximumPanelWidth) {
        return _createResult(
          leafCount: 2,
          totalPanels: totalPanels,
          standardPanelCount: standardPanelCount,
          startPanelCount: startPanelCount,
          standardPanelWidth: standardPanelWidth,
          startPanelWidth: startPanelWidth,
        );
      }

      totalPanels += 4;
    }
  }

  static AcomagicResult _createResult({
    required int leafCount,
    required int totalPanels,
    required int standardPanelCount,
    required int startPanelCount,
    required int standardPanelWidth,
    required int startPanelWidth,
  }) {
    final panelsPerLeaf =
        leafCount == 1 ? totalPanels : totalPanels ~/ 2;

    final storageDepth = _calculateStorage(panelsPerLeaf);

    return AcomagicResult(
      leafCount: leafCount,
      totalPanels: totalPanels,
      panelsPerLeaf: panelsPerLeaf,
      standardPanelCount: standardPanelCount,
      startPanelCount: startPanelCount,
      standardPanelWidth: standardPanelWidth,
      startPanelWidth: startPanelWidth,
      storageDepth: storageDepth,
    );
  }

  static int _calculateStorage(int panelCount) {
    final theoreticalDepth =
        storageUprightWidth + (panelCount * panelStorageThickness);

    return (theoreticalDepth * storageMargin).ceil();
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _lengthController =
      TextEditingController(text: '4500');

  AcomagicConfiguration _configuration =
      AcomagicConfiguration.oneLeafCentered;

  @override
  void dispose() {
    _lengthController.dispose();
    super.dispose();
  }

  double? get _enteredLength {
    final normalizedValue = _lengthController.text
        .replaceAll(' ', '')
        .replaceAll(',', '.');

    return double.tryParse(normalizedValue);
  }

  AcomagicResult? get _result {
    final length = _enteredLength;

    if (length == null || length <= 0) {
      return null;
    }

    return AcomagicCalculator.calculate(
      totalLength: length,
      configuration: _configuration,
    );
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildInputCard(),
                    const SizedBox(height: 16),
                    _buildConfigurationCard(),
                    const SizedBox(height: 16),
                    if (result != null)
                      _buildResultCard(result)
                    else
                      _buildErrorCard(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Stack(
      children: [
        SizedBox(
          height: 190,
          width: double.infinity,
          child: Image.asset(
            'assets/images/hero_acomagic.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          height: 190,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.20),
                Colors.black.withValues(alpha: 0.65),
              ],
            ),
          ),
        ),
        Positioned(
          left: 18,
          right: 18,
          bottom: 18,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                width: 112,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.asset(
                  'assets/images/logo_acoplan.jpg',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ACOMAGIC',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Calcul rapide de composition',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInputCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Longueur totale',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF202020),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _lengthController,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            onChanged: (_) {
              setState(() {});
            },
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Color(0xFF202020),
            ),
            decoration: InputDecoration(
              suffixText: 'mm',
              filled: true,
              fillColor: const Color(0xFFF3F4F5),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 15,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfigurationCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Configuration',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF202020),
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.15,
            children: AcomagicConfiguration.values.map((item) {
              final selected = item == _configuration;

              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  setState(() {
                    _configuration = item;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFF005B97)
                        : const Color(0xFFF3F4F5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected
                          ? const Color(0xFF005B97)
                          : const Color(0xFFD9DDE0),
                    ),
                  ),
                  child: Text(
                    item.label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: selected
                          ? Colors.white
                          : const Color(0xFF202020),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard(AcomagicResult result) {
    final title = '${result.totalPanels} panneaux';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF202020),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (result.leafCount == 2) ...[
            const SizedBox(height: 3),
            Text(
              '${result.panelsPerLeaf} panneaux par vantail',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
              ),
            ),
          ],
          const SizedBox(height: 18),
          _resultLine(
            result.standardPanelCount == 1
                ? 'Panneau standard'
                : '${result.standardPanelCount} panneaux standards',
            '${result.standardPanelWidth} mm',
          ),
          _resultLine(
            result.startPanelCount == 1
                ? 'Panneau de départ'
                : '${result.startPanelCount} panneaux de départ',
            '${result.startPanelWidth} mm',
          ),
          const Divider(
            color: Colors.white24,
            height: 26,
          ),
          const Text(
            'Profondeur d’encombrement',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            '${result.storageDepth} mm',
            style: const TextStyle(
              color: Color(0xFF58A5D8),
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (result.leafCount == 2)
            const Text(
              'par côté',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
        ],
      ),
    );
  }

  Widget _resultLine(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFECEC),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Text(
        'Saisissez une longueur valide.',
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _card({
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}
