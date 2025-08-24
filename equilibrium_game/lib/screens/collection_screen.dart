import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/card.dart';
import '../models/homeostatic_system.dart';
import '../services/database_service.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen>
    with TickerProviderStateMixin {
  final DatabaseService _db = DatabaseService();
  
  List<GameCard> _allCards = [];
  List<GameCard> _filteredCards = [];
  List<HomeostaticSystem> _systems = [];
  
  String _selectedSystem = 'all';
  String _searchQuery = '';
  bool _isLoading = true;
  
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final cards = await _db.getCards();
      final systems = await _db.getHomeostaticSystems();
      
      setState(() {
        _allCards = cards;
        _filteredCards = cards;
        _systems = systems;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterCards() {
    setState(() {
      _filteredCards = _allCards.where((card) {
        final matchesSystem = _selectedSystem == 'all' || 
            card.effects.keys.any((biomarkerId) {
              // Verificar se o biomarcador pertence ao sistema selecionado
              return _selectedSystem == 'glicemia' && biomarkerId.contains('glicose') ||
                     _selectedSystem == 'ph_sanguineo' && biomarkerId.contains('ph') ||
                     _selectedSystem == 'temperatura' && biomarkerId.contains('temperatura');
            });
        
        final matchesSearch = _searchQuery.isEmpty ||
            card.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            card.description.toLowerCase().contains(_searchQuery.toLowerCase());
        
        return matchesSystem && matchesSearch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          'Coleção',
          style: GoogleFonts.orbitron(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1E88E5),
        foregroundColor: Colors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.style), text: 'Cartas'),
            Tab(icon: Icon(Icons.biotech), text: 'Sistemas'),
            Tab(icon: Icon(Icons.analytics), text: 'Estatísticas'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildCardsTab(),
                _buildSystemsTab(),
                _buildStatsTab(),
              ],
            ),
    );
  }

  Widget _buildCardsTab() {
    return Column(
      children: [
        // Filtros e busca
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Column(
            children: [
              // Barra de busca
              TextField(
                decoration: InputDecoration(
                  hintText: 'Buscar cartas...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF5F7FA),
                ),
                onChanged: (value) {
                  _searchQuery = value;
                  _filterCards();
                },
              ),
              const SizedBox(height: 12),
              // Filtro por sistema
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip('all', 'Todas'),
                    _buildFilterChip('glicemia', 'Glicemia'),
                    _buildFilterChip('ph_sanguineo', 'pH Sanguíneo'),
                    _buildFilterChip('temperatura', 'Temperatura'),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Grid de cartas
        Expanded(
          child: _filteredCards.isEmpty
              ? Center(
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
                        'Nenhuma carta encontrada',
                        style: GoogleFonts.roboto(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: _filteredCards.length,
                  itemBuilder: (context, index) {
                    return _buildCardItem(_filteredCards[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String value, String label) {
    final isSelected = _selectedSystem == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedSystem = value;
            _filterCards();
          });
        },
        backgroundColor: Colors.grey[200],
        selectedColor: const Color(0xFF1E88E5),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildCardItem(GameCard card) {
    return GestureDetector(
      onTap: () => _showCardDetails(card),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header da carta
            Container(
              height: 60,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _getCardTypeColor(card.type),
                    _getCardTypeColor(card.type).withOpacity(0.8),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Center(
                child: Icon(
                  _getCardTypeIcon(card.type),
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ),
            // Conteúdo da carta
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      card.name,
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getCardTypeText(card.type),
                      style: GoogleFonts.roboto(
                        fontSize: 12,
                        color: _getCardTypeColor(card.type),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      card.description,
                      style: GoogleFonts.roboto(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _systems.length,
      itemBuilder: (context, index) {
        final system = _systems[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E88E5).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _getSystemIcon(system.id),
                        color: const Color(0xFF1E88E5),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            system.name,
                            style: GoogleFonts.roboto(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            'Faixa normal: ${system.normalMin} - ${system.normalMax} ${system.unit}',
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Barra de progresso simulada
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: FractionallySizedBox(
                    widthFactor: 0.7, // Simular progresso
                    alignment: Alignment.centerLeft,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF4CAF50),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Domínio: 70%',
                  style: GoogleFonts.roboto(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Estatísticas da Coleção',
            style: GoogleFonts.orbitron(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 24),
          // Cards de estatísticas
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Total de Cartas',
                  '${_allCards.length}',
                  Icons.style,
                  const Color(0xFF1E88E5),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Sistemas',
                  '${_systems.length}',
                  Icons.biotech,
                  const Color(0xFF4CAF50),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Cartas Raras',
                  '${_allCards.where((c) => c.rarity == CardRarity.rare).length}',
                  Icons.star,
                  const Color(0xFFFF9800),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Favoritas',
                  '3', // Simulado
                  Icons.favorite,
                  const Color(0xFFE91E63),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Gráfico de distribuição por tipo
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Distribuição por Tipo',
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ..._buildTypeDistribution(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: GoogleFonts.orbitron(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: GoogleFonts.roboto(
                fontSize: 12,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildTypeDistribution() {
    final typeCount = <CardType, int>{};
    for (final card in _allCards) {
      typeCount[card.type] = (typeCount[card.type] ?? 0) + 1;
    }

    return typeCount.entries.map((entry) {
      final percentage = (entry.value / _allCards.length);
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _getCardTypeText(entry.key),
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '${entry.value} (${(percentage * 100).toInt()}%)',
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: percentage,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                _getCardTypeColor(entry.key),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  void _showCardDetails(GameCard card) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400, maxHeight: 600),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                height: 120,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _getCardTypeColor(card.type),
                      _getCardTypeColor(card.type).withOpacity(0.8),
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _getCardTypeIcon(card.type),
                        color: Colors.white,
                        size: 48,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        card.name,
                        style: GoogleFonts.orbitron(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              // Conteúdo
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tipo e raridade
                      Row(
                        children: [
                          Chip(
                            label: Text(_getCardTypeText(card.type)),
                            backgroundColor: _getCardTypeColor(card.type).withOpacity(0.1),
                            labelStyle: TextStyle(
                              color: _getCardTypeColor(card.type),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Chip(
                            label: Text(_getRarityText(card.rarity)),
                            backgroundColor: _getRarityColor(card.rarity).withOpacity(0.1),
                            labelStyle: TextStyle(
                              color: _getRarityColor(card.rarity),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Descrição
                      Text(
                        'Descrição',
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        card.description,
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          color: Colors.grey[700],
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Efeitos
                      if (card.effects.isNotEmpty) ...[
                        Text(
                          'Efeitos',
                          style: GoogleFonts.roboto(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...card.effects.entries.map((effect) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              children: [
                                Icon(
                                  effect.value.change > 0 
                                      ? Icons.arrow_upward 
                                      : Icons.arrow_downward,
                                  color: effect.value.change > 0 
                                      ? Colors.green 
                                      : Colors.red,
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '${effect.key}: ${effect.value.change > 0 ? '+' : ''}${effect.value.change}',
                                    style: GoogleFonts.roboto(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ],
                    ],
                  ),
                ),
              ),
              // Botão fechar
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E88E5),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Fechar',
                      style: GoogleFonts.roboto(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getCardTypeColor(CardType type) {
    switch (type) {
      case CardType.action:
        return const Color(0xFF1E88E5);
      case CardType.event:
        return const Color(0xFF4CAF50);
      case CardType.organ:
        return const Color(0xFFFF5722);
      case CardType.hormone:
        return const Color(0xFF9C27B0);
      case CardType.response:
        return const Color(0xFFFF9800);
    }
  }

  IconData _getCardTypeIcon(CardType type) {
    switch (type) {
      case CardType.action:
        return Icons.flash_on;
      case CardType.event:
        return Icons.event;
      case CardType.organ:
        return Icons.favorite;
      case CardType.hormone:
        return Icons.science;
      case CardType.response:
        return Icons.trending_up;
    }
  }

  String _getCardTypeText(CardType type) {
    switch (type) {
      case CardType.action:
        return 'Ação';
      case CardType.event:
        return 'Evento';
      case CardType.organ:
        return 'Órgão';
      case CardType.hormone:
        return 'Hormônio';
      case CardType.response:
        return 'Resposta';
    }
  }

  Color _getRarityColor(CardRarity rarity) {
    switch (rarity) {
      case CardRarity.common:
        return Colors.grey;
      case CardRarity.uncommon:
        return const Color(0xFF4CAF50);
      case CardRarity.rare:
        return const Color(0xFF2196F3);
      case CardRarity.epic:
        return const Color(0xFF9C27B0);
      case CardRarity.legendary:
        return const Color(0xFFFF9800);
    }
  }

  String _getRarityText(CardRarity rarity) {
    switch (rarity) {
      case CardRarity.common:
        return 'Comum';
      case CardRarity.uncommon:
        return 'Incomum';
      case CardRarity.rare:
        return 'Rara';
      case CardRarity.epic:
        return 'Épica';
      case CardRarity.legendary:
        return 'Lendária';
    }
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
        return Icons.biotech;
    }
  }
}

