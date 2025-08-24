import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Configurações de jogo
  bool _soundEnabled = true;
  bool _musicEnabled = true;
  bool _vibrationEnabled = true;
  bool _notificationsEnabled = true;
  double _soundVolume = 0.8;
  double _musicVolume = 0.6;
  
  // Configurações de acessibilidade
  bool _highContrastMode = false;
  bool _largeTextMode = false;
  bool _colorBlindMode = false;
  double _animationSpeed = 1.0;
  
  // Configurações de privacidade
  bool _analyticsEnabled = true;
  bool _crashReportsEnabled = true;
  bool _personalizedAdsEnabled = false;
  
  // Configurações de gameplay
  String _difficultyLevel = 'medium';
  bool _autoSaveEnabled = true;
  bool _hintsEnabled = true;
  int _autoSaveInterval = 30; // segundos

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          'Configurações',
          style: GoogleFonts.orbitron(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1E88E5),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            'Áudio',
            Icons.volume_up,
            [
              _buildSwitchTile(
                'Sons do jogo',
                'Efeitos sonoros e feedback de ações',
                _soundEnabled,
                (value) => setState(() => _soundEnabled = value),
              ),
              _buildSwitchTile(
                'Música de fundo',
                'Trilha sonora ambiente',
                _musicEnabled,
                (value) => setState(() => _musicEnabled = value),
              ),
              if (_soundEnabled)
                _buildSliderTile(
                  'Volume dos sons',
                  _soundVolume,
                  (value) => setState(() => _soundVolume = value),
                ),
              if (_musicEnabled)
                _buildSliderTile(
                  'Volume da música',
                  _musicVolume,
                  (value) => setState(() => _musicVolume = value),
                ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            'Gameplay',
            Icons.gamepad,
            [
              _buildDropdownTile(
                'Nível de dificuldade',
                'Ajusta a complexidade dos desafios',
                _difficultyLevel,
                {
                  'easy': 'Fácil',
                  'medium': 'Médio',
                  'hard': 'Difícil',
                  'expert': 'Especialista',
                },
                (value) => setState(() => _difficultyLevel = value!),
              ),
              _buildSwitchTile(
                'Salvamento automático',
                'Salva o progresso automaticamente',
                _autoSaveEnabled,
                (value) => setState(() => _autoSaveEnabled = value),
              ),
              if (_autoSaveEnabled)
                _buildSliderTile(
                  'Intervalo de salvamento (${_autoSaveInterval}s)',
                  _autoSaveInterval / 60.0,
                  (value) => setState(() => _autoSaveInterval = (value * 60).round()),
                  min: 0.5,
                  max: 5.0,
                ),
              _buildSwitchTile(
                'Dicas durante o jogo',
                'Mostra sugestões para iniciantes',
                _hintsEnabled,
                (value) => setState(() => _hintsEnabled = value),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            'Acessibilidade',
            Icons.accessibility,
            [
              _buildSwitchTile(
                'Alto contraste',
                'Melhora a visibilidade para baixa visão',
                _highContrastMode,
                (value) => setState(() => _highContrastMode = value),
              ),
              _buildSwitchTile(
                'Texto grande',
                'Aumenta o tamanho das fontes',
                _largeTextMode,
                (value) => setState(() => _largeTextMode = value),
              ),
              _buildSwitchTile(
                'Modo daltônico',
                'Ajusta cores para daltonismo',
                _colorBlindMode,
                (value) => setState(() => _colorBlindMode = value),
              ),
              _buildSliderTile(
                'Velocidade das animações',
                _animationSpeed,
                (value) => setState(() => _animationSpeed = value),
                min: 0.5,
                max: 2.0,
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            'Notificações',
            Icons.notifications,
            [
              _buildSwitchTile(
                'Notificações push',
                'Receber lembretes e atualizações',
                _notificationsEnabled,
                (value) => setState(() => _notificationsEnabled = value),
              ),
              _buildSwitchTile(
                'Vibração',
                'Feedback tátil durante o jogo',
                _vibrationEnabled,
                (value) => setState(() => _vibrationEnabled = value),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            'Privacidade',
            Icons.privacy_tip,
            [
              _buildSwitchTile(
                'Análise de uso',
                'Ajuda a melhorar o jogo',
                _analyticsEnabled,
                (value) => setState(() => _analyticsEnabled = value),
              ),
              _buildSwitchTile(
                'Relatórios de erro',
                'Enviar relatórios de falhas',
                _crashReportsEnabled,
                (value) => setState(() => _crashReportsEnabled = value),
              ),
              _buildSwitchTile(
                'Anúncios personalizados',
                'Anúncios baseados em interesses',
                _personalizedAdsEnabled,
                (value) => setState(() => _personalizedAdsEnabled = value),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            'Conta',
            Icons.account_circle,
            [
              _buildActionTile(
                'Perfil do jogador',
                'Gerenciar informações pessoais',
                Icons.person,
                () => _showProfileDialog(),
              ),
              _buildActionTile(
                'Progresso e conquistas',
                'Ver estatísticas detalhadas',
                Icons.emoji_events,
                () => _showProgressDialog(),
              ),
              _buildActionTile(
                'Sincronização',
                'Backup na nuvem',
                Icons.cloud_sync,
                () => _showSyncDialog(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            'Suporte',
            Icons.help,
            [
              _buildActionTile(
                'Tutorial',
                'Aprender a jogar novamente',
                Icons.school,
                () => _showTutorialDialog(),
              ),
              _buildActionTile(
                'Perguntas frequentes',
                'Respostas para dúvidas comuns',
                Icons.quiz,
                () => _showFAQDialog(),
              ),
              _buildActionTile(
                'Contato',
                'Falar com o suporte',
                Icons.contact_support,
                () => _showContactDialog(),
              ),
              _buildActionTile(
                'Avaliar o jogo',
                'Deixe sua opinião na loja',
                Icons.star_rate,
                () => _showRatingDialog(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            'Sobre',
            Icons.info,
            [
              _buildInfoTile('Versão', '1.0.0'),
              _buildInfoTile('Build', '2025.08.23'),
              _buildActionTile(
                'Licenças',
                'Bibliotecas de terceiros',
                Icons.description,
                () => _showLicensesDialog(),
              ),
              _buildActionTile(
                'Política de privacidade',
                'Como tratamos seus dados',
                Icons.policy,
                () => _showPrivacyPolicyDialog(),
              ),
              _buildActionTile(
                'Termos de uso',
                'Condições de utilização',
                Icons.gavel,
                () => _showTermsDialog(),
              ),
            ],
          ),
          const SizedBox(height: 32),
          // Botões de ação
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _resetSettings,
                  icon: const Icon(Icons.restore),
                  label: const Text('Restaurar padrões'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _saveSettings,
                  icon: const Icon(Icons.save),
                  label: const Text('Salvar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E88E5),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    return Card(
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
                Icon(icon, color: const Color(0xFF1E88E5), size: 24),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: GoogleFonts.roboto(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF1E88E5),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderTile(
    String title,
    double value,
    ValueChanged<double> onChanged, {
    double min = 0.0,
    double max = 1.0,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            onChanged: onChanged,
            activeColor: const Color(0xFF1E88E5),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownTile(
    String title,
    String subtitle,
    String value,
    Map<String, String> options,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          Text(
            subtitle,
            style: GoogleFonts.roboto(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: value,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: const Color(0xFFF5F7FA),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            items: options.entries.map((entry) {
              return DropdownMenuItem(
                value: entry.key,
                child: Text(entry.value),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Icon(icon, color: const Color(0xFF1E88E5), size: 24),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.roboto(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.roboto(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  void _resetSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Restaurar configurações'),
        content: const Text(
          'Tem certeza que deseja restaurar todas as configurações para os valores padrão?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _soundEnabled = true;
                _musicEnabled = true;
                _vibrationEnabled = true;
                _notificationsEnabled = true;
                _soundVolume = 0.8;
                _musicVolume = 0.6;
                _highContrastMode = false;
                _largeTextMode = false;
                _colorBlindMode = false;
                _animationSpeed = 1.0;
                _analyticsEnabled = true;
                _crashReportsEnabled = true;
                _personalizedAdsEnabled = false;
                _difficultyLevel = 'medium';
                _autoSaveEnabled = true;
                _hintsEnabled = true;
                _autoSaveInterval = 30;
              });
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Configurações restauradas!'),
                ),
              );
            },
            child: const Text('Restaurar'),
          ),
        ],
      ),
    );
  }

  void _saveSettings() {
    // Aqui você salvaria as configurações no banco de dados ou SharedPreferences
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Configurações salvas com sucesso!'),
        backgroundColor: Color(0xFF4CAF50),
      ),
    );
  }

  void _showProfileDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Perfil do Jogador'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFF1E88E5),
              child: Icon(Icons.person, size: 40, color: Colors.white),
            ),
            SizedBox(height: 16),
            Text('Jogador Anônimo'),
            Text('Nível 5 - Estudante'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  void _showProgressDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Progresso'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('🏆 Conquistas: 8/25'),
            SizedBox(height: 8),
            Text('🎮 Jogos completados: 15'),
            SizedBox(height: 8),
            Text('⭐ Pontuação total: 12,450'),
            SizedBox(height: 8),
            Text('📚 Artigos lidos: 4'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  void _showSyncDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sincronização'),
        content: const Text(
          'Funcionalidade em desenvolvimento.\n\nEm breve você poderá sincronizar seu progresso entre dispositivos.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Entendi'),
          ),
        ],
      ),
    );
  }

  void _showTutorialDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tutorial'),
        content: const Text(
          'Deseja reiniciar o tutorial do jogo?\n\nIsso irá mostrar novamente todas as dicas e explicações para iniciantes.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Tutorial será exibido no próximo jogo!'),
                ),
              );
            },
            child: const Text('Iniciar'),
          ),
        ],
      ),
    );
  }

  void _showFAQDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Perguntas Frequentes'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Como jogar?',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Use cartas para equilibrar os sistemas biológicos.'),
              SizedBox(height: 12),
              Text(
                'Como ganhar pontos?',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Complete desafios rapidamente e com eficiência.'),
              SizedBox(height: 12),
              Text(
                'O que são biomarcadores?',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Indicadores dos sistemas homeostáticos do corpo.'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  void _showContactDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contato'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('📧 Email: suporte@equilibrium.com'),
            SizedBox(height: 8),
            Text('🌐 Site: www.equilibrium.com'),
            SizedBox(height: 8),
            Text('📱 Redes sociais: @EquilibriumGame'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  void _showRatingDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Avaliar o Jogo'),
        content: const Text(
          'Gostou do Equilibrium?\n\nSua avaliação nos ajuda a melhorar e alcançar mais estudantes!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Mais tarde'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Obrigado pelo feedback!'),
                ),
              );
            },
            child: const Text('Avaliar'),
          ),
        ],
      ),
    );
  }

  void _showLicensesDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Licenças'),
        content: const SingleChildScrollView(
          child: Text(
            'Flutter SDK - BSD License\n'
            'Google Fonts - Apache License 2.0\n'
            'Material Icons - Apache License 2.0\n'
            'SQLite - Public Domain\n'
            '\nEste jogo foi desenvolvido com tecnologias open source.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyPolicyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Política de Privacidade'),
        content: const SingleChildScrollView(
          child: Text(
            'Respeitamos sua privacidade e protegemos seus dados.\n\n'
            '• Coletamos apenas dados necessários para o funcionamento\n'
            '• Não compartilhamos informações pessoais\n'
            '• Dados de progresso ficam no seu dispositivo\n'
            '• Você pode desativar análises a qualquer momento\n\n'
            'Para mais detalhes, visite nosso site.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  void _showTermsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Termos de Uso'),
        content: const SingleChildScrollView(
          child: Text(
            'Ao usar este aplicativo, você concorda com:\n\n'
            '• Uso educacional e pessoal\n'
            '• Não redistribuição do conteúdo\n'
            '• Respeito às diretrizes da comunidade\n'
            '• Uso responsável das informações médicas\n\n'
            'Este jogo é para fins educacionais e não substitui orientação médica profissional.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }
}

