import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/game_session.dart';
import '../models/game_event.dart';
import 'main_menu_screen.dart';
import 'game_selection_screen.dart';
import 'gameplay_screen.dart';

class GameResultScreen extends StatefulWidget {
  final GameSession session;
  final GameEvent event;

  const GameResultScreen({
    super.key,
    required this.session,
    required this.event,
  });

  @override
  State<GameResultScreen> createState() => _GameResultScreenState();
}

class _GameResultScreenState extends State<GameResultScreen>
    with TickerProviderStateMixin {
  late AnimationController _resultController;
  late AnimationController _statsController;
  late AnimationController _buttonsController;
  
  late Animation<double> _resultAnimation;
  late Animation<double> _statsAnimation;
  late Animation<Offset> _buttonsAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startAnimations();
  }

  void _setupAnimations() {
    _resultController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _statsController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _buttonsController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _resultAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _resultController,
      curve: Curves.elasticOut,
    ));

    _statsAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _statsController,
      curve: Curves.easeOutCubic,
    ));

    _buttonsAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _buttonsController,
      curve: Curves.easeOutCubic,
    ));
  }

  void _startAnimations() async {
    await _resultController.forward();
    await _statsController.forward();
    await _buttonsController.forward();
  }

  @override
  void dispose() {
    _resultController.dispose();
    _statsController.dispose();
    _buttonsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: widget.session.isSuccessful
                ? [
                    const Color(0xFF4CAF50),
                    const Color(0xFF388E3C),
                    const Color(0xFF2E7D32),
                  ]
                : [
                    const Color(0xFFFF5722),
                    const Color(0xFFE64A19),
                    const Color(0xFFD84315),
                  ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Expanded(
                  flex: 2,
                  child: _buildResultHeader(),
                ),
                Expanded(
                  flex: 3,
                  child: _buildStatsSection(),
                ),
                Expanded(
                  flex: 1,
                  child: _buildActionButtons(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultHeader() {
    return AnimatedBuilder(
      animation: _resultAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _resultAnimation.value,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(60),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Icon(
                  widget.session.isSuccessful
                      ? Icons.check_circle
                      : Icons.cancel,
                  size: 60,
                  color: widget.session.isSuccessful
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFFFF5722),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                widget.session.isSuccessful ? 'SUCESSO!' : 'FALHOU!',
                style: GoogleFonts.orbitron(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.session.isSuccessful
                    ? 'Você restaurou o equilíbrio!'
                    : 'O sistema ficou instável',
                style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatsSection() {
    return AnimatedBuilder(
      animation: _statsAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _statsAnimation.value,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  'Estatísticas',
                  style: GoogleFonts.roboto(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF263238),
                  ),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: Column(
                    children: [
                      _buildStatRow(
                        icon: Icons.star,
                        label: 'Pontuação Final',
                        value: '${widget.session.finalScore ?? widget.session.score}',
                        color: Colors.amber,
                      ),
                      const SizedBox(height: 16),
                      _buildStatRow(
                        icon: Icons.timer,
                        label: 'Tempo Decorrido',
                        value: _formatDuration(Duration(seconds: widget.session.timeElapsed)),
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 16),
                      _buildStatRow(
                        icon: Icons.layers,
                        label: 'Turnos Jogados',
                        value: '${widget.session.currentTurn}',
                        color: Colors.green,
                      ),
                      const SizedBox(height: 16),
                      _buildStatRow(
                        icon: Icons.trending_up,
                        label: 'Dificuldade',
                        value: widget.event.getDifficultyText(),
                        color: _getSeverityColor(widget.event.severity),
                      ),
                      const SizedBox(height: 24),
                      if (widget.event.learningObjectives.isNotEmpty)
                        _buildLearningSection(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: color,
            size: 20,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.roboto(
              fontSize: 16,
              color: const Color(0xFF546E7A),
            ),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF263238),
          ),
        ),
      ],
    );
  }

  Widget _buildLearningSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Objetivos de Aprendizado',
          style: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF263238),
          ),
        ),
        const SizedBox(height: 8),
        ...widget.event.learningObjectives.take(2).map(
          (objective) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 16,
                  color: widget.session.isSuccessful
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFF546E7A),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    objective,
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      color: const Color(0xFF546E7A),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return SlideTransition(
      position: _buttonsAnimation,
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _playAgain,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: widget.session.isSuccessful
                    ? const Color(0xFF4CAF50)
                    : const Color(0xFFFF5722),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.refresh),
                  const SizedBox(width: 8),
                  Text(
                    'Jogar Novamente',
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton(
                    onPressed: _selectNewChallenge,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Novo Desafio',
                      style: GoogleFonts.roboto(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton(
                    onPressed: _goToMainMenu,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Menu Principal',
                      style: GoogleFonts.roboto(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes}m ${seconds}s';
  }

  Color _getSeverityColor(int severity) {
    switch (severity) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.lightGreen;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.deepOrange;
      case 5:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _playAgain() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => GameplayScreen(eventId: widget.event.id),
      ),
    );
  }

  void _selectNewChallenge() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => const GameSelectionScreen(),
      ),
      (route) => false,
    );
  }

  void _goToMainMenu() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => const MainMenuScreen(),
      ),
      (route) => false,
    );
  }
}

