import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/game_service.dart';

class GameStatsBar extends StatelessWidget {
  final GameStats? stats;

  const GameStatsBar({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    if (stats == null) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E88E5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  icon: Icons.star,
                  label: 'Pontos',
                  value: '${stats!.currentScore}',
                  color: Colors.amber,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  icon: Icons.layers,
                  label: 'Turno',
                  value: '${stats!.currentTurn}/${stats!.maxTurns}',
                  color: Colors.white,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  icon: Icons.timer,
                  label: 'Tempo',
                  value: _formatTime(stats!.elapsedDuration),
                  color: Colors.lightBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildProgressBars(),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 20,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.roboto(
            fontSize: 12,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBars() {
    return Column(
      children: [
        // Progresso de turnos
        Row(
          children: [
            Icon(
              Icons.layers,
              size: 16,
              color: Colors.white.withOpacity(0.8),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: LinearProgressIndicator(
                value: stats!.progressPercentage / 100,
                backgroundColor: Colors.white.withOpacity(0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                minHeight: 4,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${stats!.progressPercentage.toStringAsFixed(0)}%',
              style: GoogleFonts.roboto(
                fontSize: 12,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
          ],
        ),
        // Progresso de tempo (se houver limite)
        if (stats!.timeProgressPercentage != null) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.timer,
                size: 16,
                color: Colors.white.withOpacity(0.8),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: LinearProgressIndicator(
                  value: stats!.timeProgressPercentage! / 100,
                  backgroundColor: Colors.white.withOpacity(0.3),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    stats!.timeProgressPercentage! > 80
                        ? Colors.red
                        : stats!.timeProgressPercentage! > 60
                            ? Colors.orange
                            : Colors.white,
                  ),
                  minHeight: 4,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                stats!.remainingTime != null
                    ? _formatTime(stats!.remainingTime!)
                    : '--:--',
                style: GoogleFonts.roboto(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  String _formatTime(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}

