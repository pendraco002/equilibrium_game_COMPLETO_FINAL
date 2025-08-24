import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EncyclopediaScreen extends StatefulWidget {
  const EncyclopediaScreen({super.key});

  @override
  State<EncyclopediaScreen> createState() => _EncyclopediaScreenState();
}

class _EncyclopediaScreenState extends State<EncyclopediaScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';

  final List<EncyclopediaEntry> _entries = [
    EncyclopediaEntry(
      id: 'homeostase',
      title: 'Homeostase',
      category: 'Conceitos Fundamentais',
      summary: 'Processo de autorregulação que mantém o equilíbrio interno do organismo.',
      content: '''
# Homeostase

A **homeostase** é um dos conceitos mais fundamentais da biologia e medicina. Refere-se à capacidade dos organismos vivos de manter um ambiente interno estável, apesar das mudanças no ambiente externo.

## Definição

A palavra "homeostase" vem do grego *homoios* (similar) e *stasis* (estabilidade). Foi cunhada pelo fisiologista Walter Cannon em 1926, baseando-se no trabalho de Claude Bernard sobre o "meio interno".

## Características Principais

### 1. Autorregulação
- O organismo detecta mudanças automaticamente
- Ativa mecanismos de correção sem intervenção consciente
- Mantém valores dentro de faixas específicas

### 2. Feedback Negativo
- Mecanismo mais comum de controle homeostático
- Quando um valor se afasta do normal, o sistema age para corrigi-lo
- Exemplo: controle da temperatura corporal

### 3. Feedback Positivo
- Menos comum, mas importante em situações específicas
- Amplifica uma resposta até atingir um objetivo
- Exemplo: coagulação sanguínea

## Sistemas Homeostáticos Principais

### Glicemia (Açúcar no Sangue)
- **Faixa normal:** 70-100 mg/dL
- **Hormônios:** Insulina e glucagon
- **Órgãos:** Pâncreas, fígado, músculos

### pH Sanguíneo
- **Faixa normal:** 7.35-7.45
- **Sistemas:** Respiratório e renal
- **Tampões:** Bicarbonato, fosfato, proteínas

### Temperatura Corporal
- **Faixa normal:** 36.1-37.2°C
- **Centro de controle:** Hipotálamo
- **Mecanismos:** Vasodilatação, sudorese, tremor

## Importância Clínica

A manutenção da homeostase é essencial para:
- Funcionamento adequado das enzimas
- Integridade das membranas celulares
- Transporte de oxigênio e nutrientes
- Eliminação de resíduos metabólicos

## Desequilíbrios Homeostáticos

Quando a homeostase falha, podem ocorrer:
- **Diabetes:** Desregulação da glicemia
- **Acidose/Alcalose:** Alterações do pH
- **Hipertermia/Hipotermia:** Problemas térmicos
''',
      tags: ['biologia', 'fisiologia', 'regulação'],
      difficulty: 1,
      readTime: 5,
    ),
    EncyclopediaEntry(
      id: 'glicemia',
      title: 'Controle da Glicemia',
      category: 'Sistemas Homeostáticos',
      summary: 'Mecanismos de regulação dos níveis de açúcar no sangue.',
      content: '''
# Controle da Glicemia

O controle da glicemia é um dos exemplos mais estudados de homeostase, envolvendo múltiplos órgãos e hormônios trabalhando em conjunto.

## Valores de Referência

### Glicemia Normal
- **Jejum:** 70-100 mg/dL
- **Pós-prandial:** < 140 mg/dL (2h após refeição)
- **Aleatória:** < 200 mg/dL

### Estados Patológicos
- **Hipoglicemia:** < 70 mg/dL
- **Pré-diabetes:** 100-125 mg/dL (jejum)
- **Diabetes:** ≥ 126 mg/dL (jejum)

## Hormônios Reguladores

### Insulina
- **Produzida:** Células beta do pâncreas
- **Função:** Reduz a glicemia
- **Mecanismos:**
  - Facilita entrada de glicose nas células
  - Estimula síntese de glicogênio
  - Inibe gliconeogênese

### Glucagon
- **Produzido:** Células alfa do pâncreas
- **Função:** Eleva a glicemia
- **Mecanismos:**
  - Estimula quebra do glicogênio
  - Ativa gliconeogênese
  - Promove lipólise

### Hormônios Contra-reguladores
- **Adrenalina:** Resposta rápida ao estresse
- **Cortisol:** Resposta prolongada ao estresse
- **Hormônio do crescimento:** Efeito diabetogênico

## Órgãos Envolvidos

### Pâncreas
- **Ilhotas de Langerhans:** Produção hormonal
- **Células beta:** 65-80% das células das ilhotas
- **Células alfa:** 15-20% das células das ilhotas

### Fígado
- **Glicogenólise:** Quebra do glicogênio
- **Gliconeogênese:** Síntese de glicose
- **Captação de glicose:** Dependente de insulina

### Músculos
- **Maior consumidor de glicose**
- **Armazenamento de glicogênio**
- **Sensibilidade à insulina**

### Tecido Adiposo
- **Lipogênese:** Síntese de gordura
- **Lipólise:** Quebra de gordura
- **Liberação de ácidos graxos**

## Fisiopatologia

### Diabetes Tipo 1
- **Causa:** Destruição autoimune das células beta
- **Características:** Deficiência absoluta de insulina
- **Tratamento:** Insulinoterapia obrigatória

### Diabetes Tipo 2
- **Causa:** Resistência à insulina + deficiência relativa
- **Características:** Progressiva perda de função
- **Tratamento:** Mudanças de estilo de vida + medicamentos

## Aplicação no Jogo

No Equilibrium, você aprende a:
- Reconhecer sinais de hipo/hiperglicemia
- Escolher intervenções apropriadas
- Entender o timing das ações
- Balancear múltiplos fatores
''',
      tags: ['diabetes', 'insulina', 'glucagon', 'pâncreas'],
      difficulty: 2,
      readTime: 8,
    ),
    EncyclopediaEntry(
      id: 'ph_sanguineo',
      title: 'Equilíbrio Ácido-Base',
      category: 'Sistemas Homeostáticos',
      summary: 'Regulação do pH sanguíneo através de sistemas tampão e órgãos reguladores.',
      content: '''
# Equilíbrio Ácido-Base

O equilíbrio ácido-base é fundamental para o funcionamento celular adequado, sendo rigorosamente controlado pelo organismo.

## Conceitos Básicos

### pH Sanguíneo
- **Faixa normal:** 7.35-7.45
- **pH < 7.35:** Acidemia
- **pH > 7.45:** Alcalemia
- **Incompatível com vida:** < 6.8 ou > 7.8

### Sistemas Tampão

#### Sistema Bicarbonato (HCO₃⁻/H₂CO₃)
- **Mais importante:** 75% da capacidade tampão
- **Equação:** CO₂ + H₂O ⇌ H₂CO₃ ⇌ H⁺ + HCO₃⁻
- **Valores normais:**
  - HCO₃⁻: 22-26 mEq/L
  - PCO₂: 35-45 mmHg

#### Sistema Fosfato (HPO₄²⁻/H₂PO₄⁻)
- **Importância:** Principalmente intracelular
- **Função:** Tampão urinário principal

#### Sistema Proteico
- **Hemoglobina:** Principal tampão intracelular
- **Albumina:** Principal tampão plasmático

## Órgãos Reguladores

### Pulmões (Regulação Respiratória)
- **Tempo de resposta:** Minutos
- **Mecanismo:** Eliminação de CO₂
- **Controle:** Centro respiratório no bulbo

#### Compensação Respiratória
- **Acidose:** Hiperventilação (↓ CO₂)
- **Alcalose:** Hipoventilação (↑ CO₂)

### Rins (Regulação Metabólica)
- **Tempo de resposta:** Horas a dias
- **Mecanismos:**
  - Reabsorção de HCO₃⁻
  - Excreção de H⁺
  - Produção de NH₃

#### Compensação Renal
- **Acidose:** ↑ excreção H⁺, ↑ reabsorção HCO₃⁻
- **Alcalose:** ↓ excreção H⁺, ↓ reabsorção HCO₃⁻

## Distúrbios Ácido-Base

### Acidose Metabólica
- **Causa:** ↓ HCO₃⁻ ou ↑ ácidos
- **Compensação:** Hiperventilação
- **Exemplos:** Cetoacidose, insuficiência renal

### Alcalose Metabólica
- **Causa:** ↑ HCO₃⁻ ou ↓ H⁺
- **Compensação:** Hipoventilação
- **Exemplos:** Vômitos, diuréticos

### Acidose Respiratória
- **Causa:** ↑ CO₂ (hipoventilação)
- **Compensação:** ↑ reabsorção HCO₃⁻
- **Exemplos:** DPOC, depressão respiratória

### Alcalose Respiratória
- **Causa:** ↓ CO₂ (hiperventilação)
- **Compensação:** ↓ reabsorção HCO₃⁻
- **Exemplos:** Ansiedade, altitude

## Interpretação Clínica

### Análise Gasométrica
1. **Avaliar pH:** Acidemia ou alcalemia?
2. **Identificar distúrbio primário:** Metabólico ou respiratório?
3. **Verificar compensação:** Adequada ou inadequada?
4. **Calcular anion gap:** Se acidose metabólica

### Fórmulas Úteis
- **Compensação respiratória:** PCO₂ esperado = 1.5 × [HCO₃⁻] + 8 (±2)
- **Compensação metabólica:** ΔpH = 0.008 × ΔPCO₂

## No Jogo Equilibrium

Você aprenderá a:
- Interpretar gasometrias
- Identificar distúrbios primários
- Escolher tratamentos adequados
- Entender compensações fisiológicas
''',
      tags: ['pH', 'acidose', 'alcalose', 'gasometria'],
      difficulty: 3,
      readTime: 10,
    ),
    EncyclopediaEntry(
      id: 'temperatura',
      title: 'Termorregulação',
      category: 'Sistemas Homeostáticos',
      summary: 'Mecanismos de controle da temperatura corporal.',
      content: '''
# Termorregulação

A termorregulação é o processo pelo qual o organismo mantém sua temperatura interna dentro de limites compatíveis com a vida.

## Temperatura Corporal Normal

### Valores de Referência
- **Oral:** 36.1-37.2°C
- **Retal:** 36.6-37.7°C
- **Axilar:** 35.6-36.7°C
- **Timpânica:** 36.1-37.2°C

### Variações Fisiológicas
- **Circadiana:** ±1°C (menor pela manhã)
- **Menstrual:** ↑0.5°C pós-ovulação
- **Idade:** Idosos têm menor variação
- **Exercício:** Pode ↑ até 40°C

## Centro de Controle

### Hipotálamo
- **Localização:** Região pré-óptica
- **Função:** Termostato corporal
- **Neurônios:** Sensíveis à temperatura

#### Termorreceptores
- **Centrais:** Hipotálamo, medula espinal
- **Periféricos:** Pele, mucosas
- **Integração:** Hipotálamo anterior

## Mecanismos de Perda de Calor

### Radiação
- **Definição:** Emissão de ondas eletromagnéticas
- **Contribuição:** 60% em repouso
- **Fatores:** Gradiente térmico, área corporal

### Condução
- **Definição:** Transferência por contato direto
- **Contribuição:** 3% em repouso
- **Fatores:** Condutividade dos materiais

### Convecção
- **Definição:** Transferência por movimento de fluidos
- **Contribuição:** 15% em repouso
- **Fatores:** Velocidade do ar, gradiente térmico

### Evaporação
- **Definição:** Perda de calor por mudança de fase
- **Contribuição:** 22% em repouso
- **Tipos:** Sudorese e respiração

## Respostas ao Frio

### Conservação de Calor
- **Vasoconstrição:** ↓ fluxo sanguíneo cutâneo
- **Piloereção:** "Arrepios" (vestigial em humanos)
- **Postura:** Flexão para ↓ área de superfície

### Produção de Calor
- **Tremor:** Contrações musculares involuntárias
- **Termogênese química:** ↑ metabolismo
- **Atividade voluntária:** Exercício, movimento

### Termogênese Sem Tremor
- **Tecido adiposo marrom:** Rico em mitocôndrias
- **Proteína desacopladora:** UCP1
- **Importância:** Recém-nascidos e exposição crônica ao frio

## Respostas ao Calor

### Perda de Calor
- **Vasodilatação:** ↑ fluxo sanguíneo cutâneo
- **Sudorese:** Ativação das glândulas sudoríparas
- **Comportamental:** Busca por ambientes frescos

### Sudorese
- **Glândulas écrinas:** 2-4 milhões no corpo
- **Produção máxima:** 2-3 L/h
- **Composição:** Água, NaCl, ureia
- **Controle:** Sistema nervoso simpático

## Distúrbios da Termorregulação

### Hipertermia
- **Definição:** Temperatura > 37.5°C
- **Causas:** Infecção, medicamentos, ambiente
- **Tipos:**
  - Febre: Resposta controlada
  - Hipertermia: Falha do controle

### Hipotermia
- **Definição:** Temperatura < 35°C
- **Estágios:**
  - Leve: 32-35°C
  - Moderada: 28-32°C
  - Grave: < 28°C

### Golpe de Calor
- **Temperatura:** > 40°C
- **Características:** Falha da sudorese
- **Emergência médica:** Alta mortalidade

## Fatores que Afetam a Termorregulação

### Idade
- **Recém-nascidos:** Sistema imaturo
- **Idosos:** ↓ resposta termorregulatória

### Condições Médicas
- **Diabetes:** Neuropatia autonômica
- **Tireoidopatias:** Alteração do metabolismo
- **Lesões medulares:** Perda do controle

### Medicamentos
- **Anticolinérgicos:** ↓ sudorese
- **Vasodilatadores:** Alteração da redistribuição
- **Anestésicos:** Depressão do centro

## No Jogo

Você aprenderá sobre:
- Reconhecimento de hipo/hipertermia
- Mecanismos de compensação
- Intervenções terapêuticas
- Fatores de risco
''',
      tags: ['temperatura', 'hipotálamo', 'sudorese', 'termogênese'],
      difficulty: 2,
      readTime: 7,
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

  List<EncyclopediaEntry> get _filteredEntries {
    if (_searchQuery.isEmpty) return _entries;
    
    return _entries.where((entry) {
      return entry.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
             entry.summary.toLowerCase().contains(_searchQuery.toLowerCase()) ||
             entry.tags.any((tag) => tag.toLowerCase().contains(_searchQuery.toLowerCase()));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          'Enciclopédia',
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
            Tab(icon: Icon(Icons.library_books), text: 'Artigos'),
            Tab(icon: Icon(Icons.category), text: 'Categorias'),
            Tab(icon: Icon(Icons.bookmark), text: 'Favoritos'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildArticlesTab(),
          _buildCategoriesTab(),
          _buildFavoritesTab(),
        ],
      ),
    );
  }

  Widget _buildArticlesTab() {
    return Column(
      children: [
        // Barra de busca
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Buscar artigos...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: const Color(0xFFF5F7FA),
            ),
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
        ),
        // Lista de artigos
        Expanded(
          child: _filteredEntries.isEmpty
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
                        'Nenhum artigo encontrado',
                        style: GoogleFonts.roboto(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _filteredEntries.length,
                  itemBuilder: (context, index) {
                    return _buildArticleCard(_filteredEntries[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildArticleCard(EncyclopediaEntry entry) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () => _openArticle(entry),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(entry.difficulty).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      entry.category,
                      style: GoogleFonts.roboto(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: _getDifficultyColor(entry.difficulty),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${entry.readTime} min',
                        style: GoogleFonts.roboto(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Título
              Text(
                entry.title,
                style: GoogleFonts.roboto(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              // Resumo
              Text(
                entry.summary,
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              // Tags e dificuldade
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      children: entry.tags.take(3).map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            tag,
                            style: GoogleFonts.roboto(
                              fontSize: 11,
                              color: Colors.grey[700],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  Row(
                    children: List.generate(3, (index) {
                      return Icon(
                        Icons.star,
                        size: 16,
                        color: index < entry.difficulty
                            ? _getDifficultyColor(entry.difficulty)
                            : Colors.grey[300],
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesTab() {
    final categories = _entries
        .map((e) => e.category)
        .toSet()
        .toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        final categoryEntries = _entries
            .where((e) => e.category == category)
            .toList();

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
                        _getCategoryIcon(category),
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
                            category,
                            style: GoogleFonts.roboto(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            '${categoryEntries.length} artigos',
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
                const SizedBox(height: 16),
                // Preview dos artigos
                ...categoryEntries.take(2).map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () => _openArticle(entry),
                      child: Row(
                        children: [
                          Container(
                            width: 4,
                            height: 20,
                            decoration: BoxDecoration(
                              color: _getDifficultyColor(entry.difficulty),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              entry.title,
                              style: GoogleFonts.roboto(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFavoritesTab() {
    // Simulando favoritos
    final favorites = _entries.take(2).toList();

    return favorites.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.bookmark_border,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'Nenhum favorito ainda',
                  style: GoogleFonts.roboto(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Toque no ícone de coração para\nsalvar seus artigos favoritos',
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              return _buildArticleCard(favorites[index]);
            },
          );
  }

  void _openArticle(EncyclopediaEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ArticleDetailScreen(entry: entry),
      ),
    );
  }

  Color _getDifficultyColor(int difficulty) {
    switch (difficulty) {
      case 1:
        return const Color(0xFF4CAF50);
      case 2:
        return const Color(0xFFFF9800);
      case 3:
        return const Color(0xFFFF5722);
      default:
        return Colors.grey;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Conceitos Fundamentais':
        return Icons.school;
      case 'Sistemas Homeostáticos':
        return Icons.biotech;
      default:
        return Icons.article;
    }
  }
}

class ArticleDetailScreen extends StatelessWidget {
  final EncyclopediaEntry entry;

  const ArticleDetailScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          entry.title,
          style: GoogleFonts.orbitron(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1E88E5),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            onPressed: () {
              // Implementar favoritos
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Adicionado aos favoritos!'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // Implementar compartilhamento
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Funcionalidade em desenvolvimento'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header do artigo
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FA),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getDifficultyColor(entry.difficulty).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          entry.category,
                          style: GoogleFonts.roboto(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: _getDifficultyColor(entry.difficulty),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 16,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${entry.readTime} min de leitura',
                            style: GoogleFonts.roboto(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    entry.summary,
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Dificuldade
                  Row(
                    children: [
                      Text(
                        'Dificuldade: ',
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      Row(
                        children: List.generate(3, (index) {
                          return Icon(
                            Icons.star,
                            size: 16,
                            color: index < entry.difficulty
                                ? _getDifficultyColor(entry.difficulty)
                                : Colors.grey[300],
                          );
                        }),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Conteúdo do artigo
            Text(
              entry.content,
              style: GoogleFonts.roboto(
                fontSize: 16,
                color: Colors.black87,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 24),
            // Tags
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: entry.tags.map((tag) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E88E5).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '#$tag',
                    style: GoogleFonts.roboto(
                      fontSize: 12,
                      color: const Color(0xFF1E88E5),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Color _getDifficultyColor(int difficulty) {
    switch (difficulty) {
      case 1:
        return const Color(0xFF4CAF50);
      case 2:
        return const Color(0xFFFF9800);
      case 3:
        return const Color(0xFFFF5722);
      default:
        return Colors.grey;
    }
  }
}

class EncyclopediaEntry {
  final String id;
  final String title;
  final String category;
  final String summary;
  final String content;
  final List<String> tags;
  final int difficulty; // 1-3
  final int readTime; // em minutos

  EncyclopediaEntry({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.content,
    required this.tags,
    required this.difficulty,
    required this.readTime,
  });
}

