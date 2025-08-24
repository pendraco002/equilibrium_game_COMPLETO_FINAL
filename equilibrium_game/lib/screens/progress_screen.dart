import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/achievement.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  
  // Dados simulados - em produção viriam do banco de dados
  final PlayerProgress _playerProgress = PlayerProgress(
    playerId: 'player_1',
    totalXp: 2750,
    currentLevel: 8,
    gamesPlayed: 23,
    gamesWon: 15,
    totalScore: 18450,
    cardsPlayed: 156,
    perfectGames: 3,
    articlesRead: 4,
    systemMastery: {
      'glicemia': 75,
      'ph_sanguineo': 60,
      'temperatura': 45,
    },
    unlockedAchievements: [
      'first_steps',
      'getting_started',
      'first_victory',
      'winning_streak',
      'perfectionist',
      'high_scorer',
      'card_player',
      'scholar',
    ],
    achievementProgress: {
      'dedicated_player': 23,
      'champion': 15,
      'flawless_master': 3,
      'score_master': 18450,
      'card_master': 156,
      'researcher': 4,
    },
    lastPlayed: DateTime.now(),
    streakDays: 5,
  );

  final List<Achievement> _achievements = [
    Achievement(
      id: 'first_steps',
      name: 'Primeiros Passos',
      description: 'Complete seu primeiro jogo',
      iconName: 'play_arrow',
      type: AchievementType.gamesPlayed,
      rarity: AchievementRarity.common,
      requiredValue: 1,
      xpReward: 100,
    ),
    Achievement(
      id: 'getting_started',
      name: 'Começando a Jornada',
      description: 'Jogue 5 partidas',
      iconName: 'trending_up',
      type: AchievementType.gamesPlayed,
      rarity: AchievementRarity.common,
      requiredValue: 5,
      xpReward: 150,
    ),
    Achievement(
      id: 'dedicated_player',
      name: 'Jogador Dedicado',
      description: 'Jogue 25 partidas',
      iconName: 'sports_esports',
      type: AchievementType.gamesPlayed,
      rarity: AchievementRarity.uncommon,
      requiredValue: 25,
      xpReward: 300,
    ),
    Achievement(
      id: 'first_victory',
      name: 'Primeira Vitória',
      description: 'Vença seu primeiro jogo',
      iconName: 'emoji_events',
      type: AchievementType.gamesWon,
      rarity: AchievementRarity.common,
      requiredValue: 1,
      xpReward: 200,
    ),
    Achievement(
      id: 'winning_streak',
      name: 'Sequência Vitoriosa',
      description: 'Vença 10 jogos',
      iconName: 'whatshot',
      type: AchievementType.gamesWon,
      rarity: AchievementRarity.uncommon,
      requiredValue: 10,
      xpReward: 400,
    ),
    Achievement(
      id: 'champion',
      name: 'Campeão',
      description: 'Vença 50 jogos',
      iconName: 'workspace_premium',
      type: AchievementType.gamesWon,
      rarity: AchievementRarity.rare,
      requiredValue: 50,
      xpReward: 750,
    ),
    Achievement(
      id: 'perfectionist',
      name: 'Perfeccionista',
      description: 'Complete um jogo perfeito',
      iconName: 'star',
      type: AchievementType.perfectGames,
      rarity: AchievementRarity.uncommon,
      requiredValue: 1,
      xpReward: 300,
    ),
    Achievement(
      id: 'homeostasis_master',
      name: 'Mestre da Homeostase',
      description: 'Domine todos os sistemas homeostáticos',
      iconName: 'biotech',
      type: AchievementType.special,
      rarity: AchievementRarity.legendary,
      requiredValue: 1,
      xpReward: 2000,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          'Progresso',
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
            Tab(icon: Icon(Icons.person), text: 'Perfil'),
            Tab(icon: Icon(Icons.emoji_events), text: 'Conquistas'),
            Tab(icon: Icon(Icons.analytics), text: 'Estatísticas'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildProfileTab(),
          _buildAchievementsTab(),
          _buildStatsTab(),
        ],
      ),
    );
  }

  Widget _buildProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Card do perfil principal
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E88E5), Color(0xFF1976D2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Avatar e informações básicas
                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Guardião da Homeostase',
                              style: GoogleFonts.orbitron(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _playerProgress.getRankTitle(),
                              style: GoogleFonts.roboto(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(
                                  Icons.local_fire_department,
                                  size: 16,
                                  color: Colors.orange[300],
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${_playerProgress.streakDays} dias',
                                  style: GoogleFonts.roboto(
                                    fontSize: 14,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Nível e XP
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Nível ${_playerProgress.currentLevel}',
                        style: GoogleFonts.orbitron(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '${_playerProgress.xpProgressInCurrentLevel}/${_playerProgress.xpForNextLevel - _playerProgress.xpForCurrentLevel} XP',
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: _playerProgress.levelProgress,
                    backgroundColor: Colors.white.withOpacity(0.3),
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    minHeight: 8,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_playerProgress.xpNeededForNextLevel} XP para o próximo nível',
                    style: GoogleFonts.roboto(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Domínio dos sistemas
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
                    'Domínio dos Sistemas',
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildSystemMasteryItem(
                    'Glicemia',
                    Icons.bloodtype,
                    _playerProgress.systemMastery['glicemia'] ?? 0,
                    const Color(0xFFE53935),
                  ),
                  const SizedBox(height: 12),
                  _buildSystemMasteryItem(
                    'pH Sanguíneo',
                    Icons.science,
                    _playerProgress.systemMastery['ph_sanguineo'] ?? 0,
                    const Color(0xFF1E88E5),
                  ),
                  const SizedBox(height: 12),
                  _buildSystemMasteryItem(
                    'Temperatura',
                    Icons.thermostat,
                    _playerProgress.systemMastery['temperatura'] ?? 0,
                    const Color(0xFFFF9800),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Conquistas recentes
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Conquistas Recentes',
                        style: GoogleFonts.roboto(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      TextButton(
                        onPressed: () => _tabController.animateTo(1),
                        child: const Text('Ver todas'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ..._achievements
                      .where((a) => _playerProgress.unlockedAchievements.contains(a.id))
                      .take(3)
                      .map((achievement) => _buildRecentAchievementItem(achievement))
                      .toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSystemMasteryItem(String name, IconData icon, int mastery, Color color) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '$mastery%',
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              LinearProgressIndicator(
                value: mastery / 100,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 6,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecentAchievementItem(Achievement achievement) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _getRarityColor(achievement.rarity).withOpacity(0.1),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(
              _getIconData(achievement.iconName),
              color: _getRarityColor(achievement.rarity),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.name,
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  '+${achievement.xpReward} XP',
                  style: GoogleFonts.roboto(
                    fontSize: 12,
                    color: Colors.green[600],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.check_circle,
            color: Colors.green[600],
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsTab() {
    final unlockedAchievements = _achievements
        .where((a) => _playerProgress.unlockedAchievements.contains(a.id))
        .toList();
    final lockedAchievements = _achievements
        .where((a) => !_playerProgress.unlockedAchievements.contains(a.id))
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Resumo das conquistas
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: _buildAchievementSummaryItem(
                      'Desbloqueadas',
                      '${unlockedAchievements.length}',
                      '${_achievements.length}',
                      const Color(0xFF4CAF50),
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 40,
                    color: Colors.grey[300],
                  ),
                  Expanded(
                    child: _buildAchievementSummaryItem(
                      'XP Total',
                      '${unlockedAchievements.fold<int>(0, (sum, a) => sum + a.xpReward)}',
                      'XP',
                      const Color(0xFF1E88E5),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Conquistas desbloqueadas
          if (unlockedAchievements.isNotEmpty) ...[
            Text(
              'Conquistas Desbloqueadas',
              style: GoogleFonts.roboto(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            ...unlockedAchievements.map((achievement) => 
                _buildAchievementCard(achievement, true)),
            const SizedBox(height: 24),
          ],
          // Conquistas bloqueadas
          if (lockedAchievements.isNotEmpty) ...[
            Text(
              'Próximas Conquistas',
              style: GoogleFonts.roboto(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            ...lockedAchievements.map((achievement) => 
                _buildAchievementCard(achievement, false)),
          ],
        ],
      ),
    );
  }

  Widget _buildAchievementSummaryItem(String label, String value, String suffix, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.orbitron(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          suffix,
          style: GoogleFonts.roboto(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.roboto(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementCard(Achievement achievement, bool isUnlocked) {
    final progress = _playerProgress.achievementProgress[achievement.id] ?? 0;
    final progressPercent = isUnlocked ? 1.0 : (progress / achievement.requiredValue).clamp(0.0, 1.0);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Ícone da conquista
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isUnlocked 
                    ? _getRarityColor(achievement.rarity).withOpacity(0.1)
                    : Colors.grey[200],
                borderRadius: BorderRadius.circular(28),
                border: isUnlocked 
                    ? Border.all(color: _getRarityColor(achievement.rarity), width: 2)
                    : null,
              ),
              child: Icon(
                _getIconData(achievement.iconName),
                color: isUnlocked 
                    ? _getRarityColor(achievement.rarity)
                    : Colors.grey[400],
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            // Informações da conquista
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          achievement.name,
                          style: GoogleFonts.roboto(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isUnlocked ? Colors.black87 : Colors.grey[600],
                          ),
                        ),
                      ),
                      if (isUnlocked)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '+${achievement.xpReward} XP',
                            style: GoogleFonts.roboto(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.green[700],
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    achievement.description,
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      color: isUnlocked ? Colors.grey[700] : Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Barra de progresso
                  if (!isUnlocked) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$progress/${achievement.requiredValue}',
                          style: GoogleFonts.roboto(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          '${(progressPercent * 100).toInt()}%',
                          style: GoogleFonts.roboto(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: _getRarityColor(achievement.rarity),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: progressPercent,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _getRarityColor(achievement.rarity),
                      ),
                      minHeight: 6,
                    ),
                  ],
                  // Raridade
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getRarityColor(achievement.rarity).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _getRarityText(achievement.rarity),
                      style: GoogleFonts.roboto(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: _getRarityColor(achievement.rarity),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Status
            if (isUnlocked)
              Icon(
                Icons.check_circle,
                color: Colors.green[600],
                size: 24,
              )
            else
              Icon(
                Icons.lock_outline,
                color: Colors.grey[400],
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Estatísticas principais
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Jogos',
                  '${_playerProgress.gamesPlayed}',
                  Icons.sports_esports,
                  const Color(0xFF1E88E5),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Vitórias',
                  '${_playerProgress.gamesWon}',
                  Icons.emoji_events,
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
                  'Taxa de Vitória',
                  '${(_playerProgress.getWinRate() * 100).toInt()}%',
                  Icons.trending_up,
                  const Color(0xFFFF9800),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Pontuação Média',
                  '${_playerProgress.getAverageScore().toInt()}',
                  Icons.score,
                  const Color(0xFF9C27B0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Estatísticas detalhadas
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
                    'Estatísticas Detalhadas',
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailedStatItem(
                    'Total de XP',
                    '${_playerProgress.totalXp}',
                    Icons.star,
                  ),
                  _buildDetailedStatItem(
                    'Cartas jogadas',
                    '${_playerProgress.cardsPlayed}',
                    Icons.style,
                  ),
                  _buildDetailedStatItem(
                    'Jogos perfeitos',
                    '${_playerProgress.perfectGames}',
                    Icons.star_rate,
                  ),
                  _buildDetailedStatItem(
                    'Artigos lidos',
                    '${_playerProgress.articlesRead}',
                    Icons.library_books,
                  ),
                  _buildDetailedStatItem(
                    'Sequência atual',
                    '${_playerProgress.streakDays} dias',
                    Icons.local_fire_department,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Gráfico de progresso por sistema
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
                    'Progresso por Sistema',
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildSystemProgressChart(),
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

  Widget _buildDetailedStatItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1E88E5), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.roboto(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E88E5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSystemProgressChart() {
    return Column(
      children: _playerProgress.systemMastery.entries.map((entry) {
        final systemName = _getSystemName(entry.key);
        final mastery = entry.value;
        final color = _getSystemColor(entry.key);
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    systemName,
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '$mastery%',
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: mastery / 100,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 8,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Color _getRarityColor(AchievementRarity rarity) {
    switch (rarity) {
      case AchievementRarity.common:
        return Colors.grey;
      case AchievementRarity.uncommon:
        return const Color(0xFF4CAF50);
      case AchievementRarity.rare:
        return const Color(0xFF2196F3);
      case AchievementRarity.epic:
        return const Color(0xFF9C27B0);
      case AchievementRarity.legendary:
        return const Color(0xFFFF9800);
    }
  }

  String _getRarityText(AchievementRarity rarity) {
    switch (rarity) {
      case AchievementRarity.common:
        return 'Comum';
      case AchievementRarity.uncommon:
        return 'Incomum';
      case AchievementRarity.rare:
        return 'Rara';
      case AchievementRarity.epic:
        return 'Épica';
      case AchievementRarity.legendary:
        return 'Lendária';
    }
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'play_arrow':
        return Icons.play_arrow;
      case 'trending_up':
        return Icons.trending_up;
      case 'sports_esports':
        return Icons.sports_esports;
      case 'emoji_events':
        return Icons.emoji_events;
      case 'whatshot':
        return Icons.whatshot;
      case 'workspace_premium':
        return Icons.workspace_premium;
      case 'star':
        return Icons.star;
      case 'biotech':
        return Icons.biotech;
      default:
        return Icons.emoji_events;
    }
  }

  String _getSystemName(String systemId) {
    switch (systemId) {
      case 'glicemia':
        return 'Glicemia';
      case 'ph_sanguineo':
        return 'pH Sanguíneo';
      case 'temperatura':
        return 'Temperatura';
      default:
        return systemId;
    }
  }

  Color _getSystemColor(String systemId) {
    switch (systemId) {
      case 'glicemia':
        return const Color(0xFFE53935);
      case 'ph_sanguineo':
        return const Color(0xFF1E88E5);
      case 'temperatura':
        return const Color(0xFFFF9800);
      default:
        return Colors.grey;
    }
  }
}

