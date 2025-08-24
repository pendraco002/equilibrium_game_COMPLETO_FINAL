# Equilibrium: Guardiões da Homeostase

Um jogo educativo sobre homeostase desenvolvido em Flutter, onde os jogadores aprendem sobre sistemas biológicos através de mecânicas de cartas estratégicas.

## 📋 Sobre o Projeto

O **Equilibrium: Guardiões da Homeostase** é um jogo educativo que transforma o aprendizado sobre homeostase em uma experiência interativa e envolvente. Os jogadores assumem o papel de "guardiões" responsáveis por manter o equilíbrio dos sistemas biológicos através do uso estratégico de cartas de ação.

### 🎯 Objetivos Educacionais

- Compreender os conceitos fundamentais de homeostase
- Aprender sobre sistemas de regulação biológica
- Desenvolver pensamento estratégico aplicado à biologia
- Visualizar os efeitos de diferentes intervenções nos sistemas corporais

## 🎮 Como Jogar

### Menu Principal
- **Jogar**: Inicia uma nova partida
- **Coleção**: Visualiza cartas e sistemas (em desenvolvimento)
- **Enciclopédia**: Aprende sobre homeostase (em desenvolvimento)
- **Configurações**: Ajusta preferências (em desenvolvimento)

### Gameplay
1. **Seleção de Desafio**: Escolha um evento de desequilíbrio para corrigir
2. **Dashboard de Biomarcadores**: Monitore os valores dos sistemas em tempo real
3. **Cartas de Ação**: Use cartas estrategicamente para restaurar o equilíbrio
4. **Turnos Limitados**: Complete o desafio dentro do limite de turnos
5. **Pontuação**: Ganhe pontos baseados na eficiência e velocidade

### Sistemas Implementados
- **Glicemia**: Controle dos níveis de açúcar no sangue
- **pH Sanguíneo**: Manutenção do equilíbrio ácido-base
- **Temperatura Corporal**: Regulação térmica do organismo

## 🛠️ Tecnologias Utilizadas

- **Flutter 3.24.5**: Framework para desenvolvimento multiplataforma
- **Dart 3.5.4**: Linguagem de programação
- **SQLite**: Banco de dados local
- **Google Fonts**: Tipografia personalizada
- **Material Design 3**: Sistema de design

## 📁 Estrutura do Projeto

```
lib/
├── main.dart                 # Ponto de entrada da aplicação
├── models/                   # Modelos de dados
│   ├── biomarker.dart
│   ├── card.dart
│   ├── game_event.dart
│   ├── game_session.dart
│   └── homeostatic_system.dart
├── screens/                  # Telas da aplicação
│   ├── main_menu_screen.dart
│   ├── game_selection_screen.dart
│   ├── gameplay_screen.dart
│   └── game_result_screen.dart
├── services/                 # Lógica de negócio
│   ├── database_service.dart
│   └── game_service.dart
├── widgets/                  # Componentes reutilizáveis
│   ├── biomarker_dashboard.dart
│   ├── card_hand.dart
│   └── game_stats_bar.dart
└── assets/                   # Recursos estáticos
    ├── data/                 # Dados iniciais JSON
    └── icons/                # Ícones dos sistemas
```

## 🚀 Como Executar

### Pré-requisitos
- Flutter SDK 3.24.5 ou superior
- Dart SDK 3.5.4 ou superior

### Instalação
1. Clone o repositório:
```bash
git clone <url-do-repositorio>
cd equilibrium_game
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Execute o projeto:
```bash
flutter run
```

### Build para Web
```bash
flutter build web --release
```

## 🎨 Design e Interface

O jogo utiliza uma paleta de cores baseada em tons de azul, transmitindo confiança e profissionalismo médico:
- **Azul Principal**: #1E88E5
- **Azul Escuro**: #1565C0
- **Azul Profundo**: #0D47A1

### Características da Interface
- **Animações Fluidas**: Transições suaves entre telas
- **Design Responsivo**: Adaptável a diferentes tamanhos de tela
- **Feedback Visual**: Indicadores claros de estado e progresso
- **Acessibilidade**: Cores e contrastes adequados

## 📊 Mecânicas de Jogo

### Sistema de Pontuação
- **Pontos Base**: Cada carta jogada concede pontos
- **Bônus de Tempo**: Pontos extras por conclusão rápida
- **Bônus de Eficiência**: Pontos por usar menos turnos
- **Multiplicador de Dificuldade**: Baseado na complexidade do desafio

### Condições de Vitória
- Manter todos os biomarcadores na faixa normal
- Completar dentro do limite de turnos
- Evitar valores críticos que causam falha

### Progressão
- Diferentes níveis de dificuldade (1-5)
- Eventos variados para cada sistema
- Cartas com efeitos únicos e estratégicos

## 🔬 Base Científica

O jogo é fundamentado em conceitos reais de fisiologia:
- **Homeostase**: Manutenção do equilíbrio interno
- **Feedback Negativo**: Mecanismos de correção automática
- **Sistemas de Regulação**: Hormônios, enzimas e órgãos
- **Valores de Referência**: Baseados em dados médicos reais

## 🎓 Aplicação Educacional

### Público-Alvo
- Estudantes de biologia e medicina
- Professores de ciências
- Entusiastas da educação científica

### Benefícios Pedagógicos
- **Aprendizado Ativo**: Participação direta no processo
- **Visualização**: Representação gráfica dos conceitos
- **Gamificação**: Motivação através de elementos de jogo
- **Feedback Imediato**: Correção e orientação em tempo real

## 🔧 Desenvolvimento Futuro

### Funcionalidades Planejadas
- **Modo Multiplayer**: Competição entre jogadores
- **Editor de Cartas**: Criação de conteúdo personalizado
- **Mais Sistemas**: Cardiovascular, respiratório, renal
- **Relatórios de Progresso**: Acompanhamento do aprendizado
- **Integração com LMS**: Conexão com plataformas educacionais

### Melhorias Técnicas
- **Sincronização em Nuvem**: Salvamento online do progresso
- **Análise de Dados**: Métricas de engajamento e aprendizado
- **Acessibilidade Avançada**: Suporte para deficiências visuais
- **Localização**: Suporte a múltiplos idiomas

## 📄 Licença

Este projeto é desenvolvido para fins educacionais. Todos os direitos reservados.

## 👥 Contribuição

Para contribuir com o projeto:
1. Faça um fork do repositório
2. Crie uma branch para sua feature
3. Commit suas mudanças
4. Abra um Pull Request

## 📞 Contato

Para dúvidas, sugestões ou colaborações, entre em contato através dos canais oficiais do projeto.

---

**Equilibrium: Guardiões da Homeostase** - Transformando educação em ciências através da gamificação! 🎮🧬
