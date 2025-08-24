import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/database_service.dart';
import '../models/game_event.dart';
import '../models/homeostatic_system.dart';
import 'gameplay_screen.dart';

class GameSelectionScreen extends StatefulWidget {
  const GameSelectionScreen({super.key});

  @override
  State<GameSelectionScreen> createState() => _GameSelectionScreenState();
}

class _GameSelectionScreenState extends State<GameSelectionScreen> {
  final DatabaseService _db = DatabaseService();
  List<GameEvent> _events = [];
  List<HomeostaticSystem> _systems = [];
  bool _isLoading = true;
  String? _selectedSystemId;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final events = await _db.getGameEvents();
      final systems = await _db.getHomeostaticSystems();
      
      setState(() {
        _events = events;
        _systems = systems;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showError('Erro ao carregar dados: $e');
    }
  }

  List<GameEvent> get _filteredEvents {
    if (_selectedSystemId == null) return _events;
    return _events.where((event) => event.homeostaticSystemId == _selectedSystemId).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Selecionar Desafio',
          style: GoogleFonts.roboto(
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xFF1E88E5),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildSystemFilter(),
                Expanded(
                  child: _buildEventsList(),
                ),
              ],
            ),
    );
  }

  Widget _buildSystemFilter() {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sistema Homeostático',
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildSystemChip(
                  id: null,
                  name: 'Todos',
                  icon: Icons.all_inclusive,
                  isSelected: _selectedSystemId == null,
                ),
                const SizedBox(width: 8),
                ..._systems.map((system) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _buildSystemChip(
                        id: system.id,
                        name: system.name,
                        icon: _getSystemIcon(system.id),
                        isSelected: _selectedSystemId == system.id,
                      ),
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSystemChip({
    required String? id,
    required String name,
    required IconData icon,
    required bool isSelected,
  }) {
    return FilterChip(
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedSystemId = selected ? id : null;
        });
      },
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: isSelected ? Colors.white : const Color(0xFF1E88E5),
          ),
          const SizedBox(width: 6),
          Text(
            name,
            style: GoogleFonts.roboto(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : const Color(0xFF1E88E5),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      selectedColor: const Color(0xFF1565C0),
      checkmarkColor: Colors.white,
      elevation: 2,
      pressElevation: 4,
    );
  }

  Widget _buildEventsList() {
    final filteredEvents = _filteredEvents;

    if (filteredEvents.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Nenhum desafio encontrado',
              style: GoogleFonts.roboto(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredEvents.length,
      itemBuilder: (context, index) {
        final event = filteredEvents[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildEventCard(event),
        );
      },
    );
  }

  Widget _buildEventCard(GameEvent event) {
    final system = _systems.firstWhere(
      (s) => s.id == event.homeostaticSystemId,
      orElse: () => const HomeostaticSystem(
        id: '',
        name: 'Sistema Desconhecido',
        minValue: 0,
        maxValue: 100,
        normalMin: 0,
        normalMax: 100,
      ),
    );

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _startGame(event),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: _getSeverityColor(event.severity).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getSystemIcon(system.id),
                      color: _getSeverityColor(event.severity),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event.name,
                          style: GoogleFonts.roboto(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF263238),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          system.name,
                          style: GoogleFonts.roboto(
                            fontSize: 14,
                            color: const Color(0xFF546E7A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildDifficultyBadge(event.severity),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                event.description,
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: const Color(0xFF37474F),
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildInfoChip(
                    icon: Icons.timer,
                    label: event.timeLimit != null
                        ? '${event.timeLimit! ~/ 60}min'
                        : 'Sem limite',
                    color: Colors.blue,
                  ),
                  const SizedBox(width: 8),
                  _buildInfoChip(
                    icon: Icons.star,
                    label: '${event.basePoints} pts',
                    color: Colors.amber,
                  ),
                  const SizedBox(width: 8),
                  _buildInfoChip(
                    icon: Icons.layers,
                    label: '${event.duration} turnos',
                    color: Colors.green,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyBadge(int severity) {
    final color = _getSeverityColor(severity);
    final text = _getSeverityText(severity);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        text,
        style: GoogleFonts.roboto(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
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
            label,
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

  IconData _getSystemIcon(String systemId) {
    switch (systemId) {
      case 'glicemia':
        return Icons.bloodtype;
      case 'ph_sanguineo':
        return Icons.science;
      case 'temperatura':
        return Icons.thermostat;
      default:
        return Icons.favorite;
    }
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

  String _getSeverityText(int severity) {
    switch (severity) {
      case 1:
        return 'Muito Fácil';
      case 2:
        return 'Fácil';
      case 3:
        return 'Médio';
      case 4:
        return 'Difícil';
      case 5:
        return 'Muito Difícil';
      default:
        return 'Desconhecido';
    }
  }

  void _startGame(GameEvent event) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => GameplayScreen(eventId: event.id),
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
}

