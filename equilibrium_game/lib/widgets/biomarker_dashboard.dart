import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/biomarker.dart';
import '../models/homeostatic_system.dart';

class BiomarkerDashboard extends StatelessWidget {
  final List<Biomarker> biomarkers;
  final Map<String, double> currentValues;
  final List<HomeostaticSystem> systems;

  const BiomarkerDashboard({
    super.key,
    required this.biomarkers,
    required this.currentValues,
    required this.systems,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Estado dos Biomarcadores',
            style: GoogleFonts.roboto(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF263238),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: biomarkers.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    itemCount: biomarkers.length,
                    itemBuilder: (context, index) {
                      final biomarker = biomarkers[index];
                      final currentValue = currentValues[biomarker.id] ?? biomarker.currentValue;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildBiomarkerCard(biomarker, currentValue),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.monitor_heart_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Nenhum biomarcador disponível',
            style: GoogleFonts.roboto(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBiomarkerCard(Biomarker biomarker, double currentValue) {
    final system = _getSystemForBiomarker(biomarker);
    final isInNormalRange = system?.isValueInNormalRange(currentValue) ?? false;
    final percentage = system?.getPercentageInRange(currentValue) ?? 50.0;
    final deviation = currentValue - biomarker.targetValue;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              isInNormalRange
                  ? Colors.green.withOpacity(0.05)
                  : Colors.red.withOpacity(0.05),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _getBiomarkerColor(biomarker).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getBiomarkerIcon(biomarker),
                    color: _getBiomarkerColor(biomarker),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        biomarker.name,
                        style: GoogleFonts.roboto(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF263238),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        system?.name ?? 'Sistema Desconhecido',
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          color: const Color(0xFF546E7A),
                        ),
                      ),
                    ],
                  ),
                ),
                _buildStatusIndicator(isInNormalRange),
              ],
            ),
            const SizedBox(height: 16),
            _buildValueDisplay(biomarker, currentValue, system),
            const SizedBox(height: 12),
            _buildProgressBar(percentage, isInNormalRange),
            const SizedBox(height: 8),
            _buildRangeInfo(system, biomarker.targetValue),
            if (deviation.abs() > 0.1) ...[
              const SizedBox(height: 8),
              _buildDeviationInfo(deviation, system?.unit),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIndicator(bool isNormal) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isNormal ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isNormal ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isNormal ? Icons.check_circle : Icons.warning,
            size: 16,
            color: isNormal ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 4),
          Text(
            isNormal ? 'Normal' : 'Alterado',
            style: GoogleFonts.roboto(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isNormal ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildValueDisplay(Biomarker biomarker, double currentValue, HomeostaticSystem? system) {
    return Row(
      children: [
        Text(
          'Valor Atual: ',
          style: GoogleFonts.roboto(
            fontSize: 16,
            color: const Color(0xFF546E7A),
          ),
        ),
        Text(
          '${currentValue.toStringAsFixed(1)}',
          style: GoogleFonts.roboto(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF263238),
          ),
        ),
        if (system?.unit != null) ...[
          const SizedBox(width: 4),
          Text(
            system!.unit!,
            style: GoogleFonts.roboto(
              fontSize: 14,
              color: const Color(0xFF546E7A),
            ),
          ),
        ],
        const Spacer(),
        Text(
          'Alvo: ${biomarker.targetValue.toStringAsFixed(1)}',
          style: GoogleFonts.roboto(
            fontSize: 14,
            color: const Color(0xFF546E7A),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar(double percentage, bool isNormal) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progresso',
              style: GoogleFonts.roboto(
                fontSize: 12,
                color: const Color(0xFF546E7A),
              ),
            ),
            Text(
              '${percentage.toStringAsFixed(0)}%',
              style: GoogleFonts.roboto(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF546E7A),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: percentage / 100,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(
            isNormal ? Colors.green : Colors.red,
          ),
          minHeight: 6,
        ),
      ],
    );
  }

  Widget _buildRangeInfo(HomeostaticSystem? system, double targetValue) {
    if (system == null) return const SizedBox.shrink();

    return Row(
      children: [
        Expanded(
          child: Text(
            'Faixa Normal: ${system.normalMin.toStringAsFixed(1)} - ${system.normalMax.toStringAsFixed(1)}',
            style: GoogleFonts.roboto(
              fontSize: 12,
              color: const Color(0xFF546E7A),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDeviationInfo(double deviation, String? unit) {
    final isPositive = deviation > 0;
    final color = isPositive ? Colors.red : Colors.blue;
    final icon = isPositive ? Icons.trending_up : Icons.trending_down;
    final text = isPositive ? 'Acima do alvo' : 'Abaixo do alvo';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            '$text: ${deviation.abs().toStringAsFixed(1)}${unit ?? ''}',
            style: GoogleFonts.roboto(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  HomeostaticSystem? _getSystemForBiomarker(Biomarker biomarker) {
    // Implementação simplificada - em um caso real, usaria os sistemas carregados
    switch (biomarker.homeostaticSystemId) {
      case 'glicemia':
        return const HomeostaticSystem(
          id: 'glicemia',
          name: 'Glicemia',
          minValue: 0.0,
          maxValue: 400.0,
          normalMin: 70.0,
          normalMax: 100.0,
          unit: 'mg/dL',
        );
      case 'ph_sanguineo':
        return const HomeostaticSystem(
          id: 'ph_sanguineo',
          name: 'pH Sanguíneo',
          minValue: 6.8,
          maxValue: 7.8,
          normalMin: 7.35,
          normalMax: 7.45,
          unit: 'pH',
        );
      case 'temperatura':
        return const HomeostaticSystem(
          id: 'temperatura',
          name: 'Temperatura Corporal',
          minValue: 32.0,
          maxValue: 42.0,
          normalMin: 36.1,
          normalMax: 37.2,
          unit: '°C',
        );
      default:
        return null;
    }
  }

  IconData _getBiomarkerIcon(Biomarker biomarker) {
    switch (biomarker.homeostaticSystemId) {
      case 'glicemia':
        return Icons.bloodtype;
      case 'ph_sanguineo':
        return Icons.science;
      case 'temperatura':
        return Icons.thermostat;
      default:
        return Icons.monitor_heart;
    }
  }

  Color _getBiomarkerColor(Biomarker biomarker) {
    switch (biomarker.homeostaticSystemId) {
      case 'glicemia':
        return const Color(0xFF2196F3);
      case 'ph_sanguineo':
        return const Color(0xFF9C27B0);
      case 'temperatura':
        return const Color(0xFFFF5722);
      default:
        return const Color(0xFF607D8B);
    }
  }
}

