import 'package:flutter/material.dart';
import '../models/release_notes_model.dart';

class ReleaseNotesCatalog {
  /// Lista de notas de versão ordenadas da mais recente para a mais antiga
  static const List<ReleaseNoteVersion> allVersions = [
    ReleaseNoteVersion(
      versionName: '2.0.19',
      buildNumber: 28,
      title: 'Manter Tela Ligada e Motor Gráfico Impeller',
      releaseDate: '07 de Dezembro de 2026',
      highlight:
          'Nova opção "Manter Tela Ligada" (global nas Configurações do Sistema ou individual na Leitura da Bíblia) e atualização completa do motor Android (Gradle 9.5, AGP 9.3.1, Kotlin 2.4.20 e Impeller).',
      items: [
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Manter Tela Ligada (Global e por Tela)',
          description:
              'Ative nas Configurações do Sistema para manter a tela acesa em todo o app, ou ative apenas nas Configurações de Leitura da Bíblia para manter a tela ligada somente durante a leitura.',
          customIcon: Icons.stay_primary_portrait_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Motor Android e Renderização Impeller',
          description:
              'Atualização do ambiente Android para Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20 e renderização nativa Impeller para animações mais fluidas.',
          customIcon: Icons.speed_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.18',
      buildNumber: 27,
      title: 'Player Espaçoso sem Reticências e Sanitização do Devocional',
      releaseDate: '20 de Novembro de 2026',
      highlight:
          'Remodelação visual completa do player da Harpa Cristã para exibição total do título e tempo sem reticências em qualquer tela, e decodificação universal de entidades HTML (como &#39;) no Devocional Diário.',
      items: [
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Remodelação do Player de Áudio',
          description:
              'O título "Ouvir Hino" e o contador de tempo agora ocupam a largura total superior do card ao lado dos botões Play e Download, com os controles secundários (10s voltar, velocidade e 10s avançar) elegantemente centralizados abaixo da barra de progresso, eliminando qualquer corte de texto (...) em qualquer celular.',
          customIcon: Icons.music_note_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Sanitização de Entidades HTML no Devocional',
          description:
              'Corrigida a exibição de símbolos e códigos HTML residuais (como &#39; e aspas codificadas) no Devocional Diário, garantindo leitura limpa na tela, no compartilhamento e no áudio TTS.',
          customIcon: Icons.auto_awesome_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.17',
      buildNumber: 26,
      title: 'Player Harpa Minimalista e Otimização de Layout Responsivo',
      releaseDate: '20 de Novembro de 2026',
      highlight:
          'Remoção completa de tags e badges desnecessárias no player da Harpa Cristã para um visual limpo e minimalista, eliminação definitiva de overflow horizontal em telas móveis compactas e refinamento das dimensões dos controles.',
      items: [
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Design Minimalista do Player de Áudio',
          description:
              'Removidas todas as marcações de texto (PWA/Web, Streaming, Offline) do corpo do player, mantendo o título "Ouvir Hino" e o contador de tempo de forma limpa e direta.',
          customIcon: Icons.clean_hands_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Correção de RenderFlex Overflow no Android',
          description:
              'Ajustados os espaçamentos e limites de largura dos controles em telas menores, garantindo layout 100% responsivo e livre de erros visuais em qualquer celular.',
          customIcon: Icons.smartphone_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.16',
      buildNumber: 25,
      title: 'Player Unificado da Harpa Cristã, Streaming HTTP 206 e Indicador de Carregamento',
      releaseDate: '20 de Novembro de 2026',
      highlight:
          'Padronização do player da Harpa Cristã no Android com o visual compacto elegante das demais telas, adição de indicador visual de carregamento (spinner) ao tocar para ouvir via streaming, suporte a Range Requests (HTTP 206) no proxy Cloudflare e download offline integrado no próprio card.',
      items: [
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Player Unificado e Compacto no Android',
          description:
              'Substituição dos botões duplos volumosos pelo card compacto padrão com botão circular de Play, tempo decorrido/total, controle de velocidade, avanço/retrocesso de 10s e botão de download.',
          customIcon: Icons.play_circle_fill_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Indicador Visual de Carregamento / Buffering',
          description:
              'Feedback imediato ao iniciar o streaming: o botão de Play exibe animação de carregamento circular enquanto conecta ao Telegram e prepara o áudio.',
          customIcon: Icons.hourglass_top_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Streaming Nativo e Instantâneo (HTTP 206)',
          description:
              'Ponte Cloudflare Worker aprimorada com suporte a cabeçalhos Accept-Ranges e autenticação via query param, garantindo início de reprodução quase em tempo real no Web e Android.',
          customIcon: Icons.bolt_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.15',
      buildNumber: 24,
      title: 'Streaming Harpa Cristã via Telegram, Resolução de Versículos e Melhorias Devocional',
      releaseDate: '19 de Novembro de 2026',
      highlight:
          'Migração do acervo de 640 hinos da Harpa Cristã para streaming oficial de alta velocidade via canal do Telegram (@HinosHarpa), suporte a reprodução Blob no Web/PWA, resolução imediata de referências bíblicas no Devocional Diário e limpeza automática de códigos Strong.',
      items: [
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Streaming e Download da Harpa Cristã via Telegram',
          description:
              'Todos os 640 hinos da Harpa Cristã agora contam com streaming ultrarrápido pelo canal oficial do Telegram (@HinosHarpa), com reprodução contínua no Web/PWA e download seguro para escuta offline.',
          customIcon: Icons.music_note_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Resolução de Referências Bíblicas no Devocional',
          description:
              'Versículos citados no Devocional Diário agora abrem instantaneamente em janela dedicada sem cobrir a barra lateral, com remoção automática de tags técnicas e tags Strong.',
          customIcon: Icons.menu_book_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Busca e Seleção Acentuada na Harpa Cristã',
          description:
              'Aprimoramento do algoritmo de pesquisa da Harpa Cristã com suporte a acentuação e abertura direta do hino pesquisado na lista.',
          customIcon: Icons.search_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.14',
      buildNumber: 23,
      title: 'Navegação Adaptativa, Isolamento de Fontes e Auto-Cura SQLite Web',
      releaseDate: '13 de Novembro de 2026',
      highlight:
          'Eliminação de colisões na navegação em tablets e telas largas, detecção dos 3 botões do sistema na Safe Area para evitar setas redundantes, isolamento contextual de fontes por tela e correção definitiva do worker SQLite no Web.',
      items: [
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Navegação Adaptativa e Detecção de Botões do Sistema',
          description:
              'Detecção inteligente dos 3 botões clássicos de navegação do dispositivo na Safe Area para ocultar setas de voltar desnecessárias, além de eliminação de colisões com o botão de recolher da barra lateral.',
          customIcon: Icons.navigation_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Isolamento de Tipografia por Contexto',
          description:
              'Ajustes de fonte e tamanho na Bíblia agora afetam exclusivamente a leitura bíblica, enquanto no Devocional afetam apenas o devocional, mantendo as preferências do sistema globais e isoladas.',
          customIcon: Icons.format_size_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Expansão do Catálogo Tipográfico',
          description:
              'Todas as 24 famílias de fontes modernas e serifadas agora estão integradas e disponíveis uniformemente em todas as telas de leitura e configuração.',
          customIcon: Icons.font_download_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Correção Definitiva SQLite Web & Concordância Strong',
          description:
              'Atualização do web worker (sqflite_sw.js 1.2.0), validação real com teste de query e eliminação de escritas indevidas em bases read-only no ambiente Web.',
          customIcon: Icons.build_circle_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.13',
      buildNumber: 22,
      title: 'Auto-cura da Concordância Strong (ARA_S) e Encaixe Dinâmico da Barra de Seleção',
      releaseDate: '12 de Novembro de 2026',
      highlight:
          'Correção definitiva da concordância Strong com validação de integridade mágica SQLite e restauração automática, além de adaptação refinada da barra de seleção com encaixe no rodapé e respeito à safe area.',
      items: [
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Correção e Auto-Cura da Concordância Strong (ARA_S)',
          description:
              'Implementada validação do cabeçalho binário SQLite 3 e mecanismo de auto-recuperação que detecta e restaura módulos corrompidos sem travar a navegação.',
          customIcon: Icons.auto_stories_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Encaixe Inteligente da Barra de Seleção',
          description:
              'A barra de ações ao selecionar versículos agora desce suavemente para o rodapé da tela quando o áudio estiver recolhido, com proteção total para a Safe Area do dispositivo.',
          customIcon: Icons.view_agenda_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.11',
      buildNumber: 20,
      title: 'Tipografia Global Dinâmica, Novo Design de Novidades e Acessibilidade',
      releaseDate: '08 de Novembro de 2026',
      highlight:
          'Aplicação em tempo real de fontes customizadas e escalonamento de texto em todo o aplicativo para acessibilidade, reformulação completa da tela de novidades com tópicos escaneáveis e novo botão de fechar nas configurações.',
      items: [
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Tipografia e Escala de Texto em Todo o Aplicativo',
          description:
              'A troca de fonte e o ajuste de tamanho agora se aplicam dinamicamente a 100% das telas do app (cards, títulos, loja, comunidade e estudos), com suporte avançado a acessibilidade.',
          customIcon: Icons.font_download_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Nova Tela de Notas de Lançamento',
          description:
              'Design moderno, arejado e celebrativo com categorização automática e tópicos escaneáveis para comunicados do administrador e novidades da versão.',
          customIcon: Icons.auto_awesome_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Botão de Fechar [X] e Altura Completa nas Configurações',
          description:
              'Adicionado botão de fechar no topo e visualização completa para facilitar o fechamento em todos os modelos de smartphone.',
          customIcon: Icons.close_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Correção de Overflows e Alinhamentos',
          description:
              'Resolução de estouros visuais na barra de título do chat IATheos, alinhamento do menu de perfil em tablets e proteção do leitor bíblico contra duplo escalonamento.',
          customIcon: Icons.healing_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.8',
      buildNumber: 17,
      title: 'Menu Lateral Completo em Tablets, TopBars Otimizadas & Curadoria',
      releaseDate: '06 de Novembro de 2026',
      highlight:
          'Barra de navegação lateral em tablets e web expandida com acesso direto a todas as ferramentas principais da Home, eliminação de barras superiores redundantes em telas e abas, ordenação alfabética (A-Z) no acervo de estudos e curadoria aprimorada sem links de download externos.',
      items: [
        // ── Novos Recursos (Implementações) ─────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Menu Lateral Completo no Modo Tablet e Web',
          description:
              'A barra lateral agora inclui atalhos diretos e instantâneos para Plano de Estudo, Dicionário e Concordância, Biblioteca de Livros, IATheos Teologia, Comentários e Comunidade.',
          customIcon: Icons.view_sidebar_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Ordenação Alfabética (A-Z) nos Estudos Bíblicos',
          description:
              'Mais de 600 estudos teológicos agora organizados em perfeita ordem alfabética para facilitar a navegação e localização de temas e passagens bíblicas.',
          customIcon: Icons.sort_by_alpha_rounded,
        ),

        // ── Modificações & Melhorias ─────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Remoção de TopBars Redundantes em Tablets',
          description:
              'Eliminação da barra de cabeçalho duplicada (KeryxApp, sino, loja e avatar) em telas e abas integradas, oferecendo uma experiência ampla e limpa no tablet e desktop.',
          customIcon: Icons.fullscreen_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Curadoria Focada do Acervo de Estudos',
          description:
              'Remoção de itens de instaladores externos e downloads de software, mantendo o catálogo exclusivamente com artigos, teologia e reflexões bíblicas.',
          customIcon: Icons.cleaning_services_rounded,
        ),

        // ── Correções (Bugs) ─────────────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Correção de Overflow e Transições Fluidas',
          description:
              'Ajuste de margens na barra de categorias dos estudos evitando erros de layout, e transição instantânea sem recarregamento ao alternar telas no tablet.',
          customIcon: Icons.speed_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.7',
      buildNumber: 16,
      title: 'Acervo de Estudos Bíblicos, Multiplanos de Leitura & Otimizações',
      releaseDate: '06 de Novembro de 2026',
      highlight:
          'Novo acervo integrado com mais de 600 estudos bíblicos teológicos e exegéticos offline, suporte a múltiplos planos de leitura simultâneos, leitor dedicado de artigos teológicos, curadoria do catálogo e refinamentos visuais de performance.',
      items: [
        // ── Novos Recursos (Implementações) ─────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Acervo de Estudos Bíblicos Integrado',
          description:
              'Acesse diretamente no aplicativo mais de 600 estudos teológicos, doutrinários e exegéticos categorizados, com busca instantânea e banco SQLite local veloz.',
          customIcon: Icons.menu_book_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Multiplanos de Leitura Bíblica',
          description:
              'Agora você pode iniciar e acompanhar múltiplos planos de leitura bíblica simultaneamente (Cronológico, Canônico, Evangelhos, Cartas Paulinas), alternando entre eles com facilidade.',
          customIcon: Icons.event_note_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Leitor Dedicado de Estudos Teológicos',
          description:
              'Leitura confortável com tipografia aprimorada, tempo estimado de leitura, badges de categoria e ferramentas de compartilhamento.',
          customIcon: Icons.article_rounded,
        ),

        // ── Modificações & Melhorias ─────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Curadoria Exclusiva de Conteúdo Teológico',
          description:
              'Catálogo refinado e filtrado para conter exclusivamente artigos e reflexões de teologia, removendo instaladores ou links externos de programas.',
          customIcon: Icons.auto_awesome_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Navegação Simplificada e Limpa',
          description:
              'Remoção de elementos visuais redundantes na Loja e eliminação de setas de retorno desnecessárias em telas integradas à navegação principal.',
          customIcon: Icons.clean_hands_rounded,
        ),

        // ── Correções (Bug Fixes) ───────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Fluidez do Teclado na Pesquisa de PDFs',
          description:
              'Otimização na renderização do campo de busca na biblioteca de PDFs, garantindo abertura e fechamento suave do teclado sem travamentos.',
          customIcon: Icons.speed_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Correção de Overflow no Plano de Estudos',
          description:
              'Eliminação de quebra de layout de pixels no cartão de reflexão diária da aba Hoje.',
          customIcon: Icons.check_circle_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.6',
      buildNumber: 15,
      title: 'Estilo da Barra de Navegação, Histórico de IA & Otimizações',
      releaseDate: '04 de Novembro de 2026',
      highlight:
          'Opção de escolher entre barra de navegação Fixa ou Flutuante nas configurações, alinhamento milimétrico do rodapé sem frestas, histórico de IA Theos, formatação visual refinada e grandes otimizações de performance.',
      items: [
        // ── Novos Recursos (Implementações) ─────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Estilo de Barra de Navegação',
          description:
              'Escolha nas configurações do app entre a barra Flutuante moderna ou a barra Fixa no rodapé inferior, com persistência automática no aparelho.',
          customIcon: Icons.view_sidebar_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Histórico de Conversas da IA Theos',
          description:
              'Acesse e retome diálogos anteriores com a IA teológica diretamente no aplicativo através do novo painel de histórico de conversas.',
          customIcon: Icons.history_rounded,
        ),

        // ── Modificações & Melhorias ─────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Formatação Visual Aprimorada na IA',
          description:
              'Respostas bíblicas e doutrinárias agora utilizam cartões visuais com citações em bloco e listas estruturadas, evitando tabelas comprimidas em smartphones.',
          customIcon: Icons.format_list_bulleted_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Performance e Economia de GPU Web',
          description:
              'Otimização no processamento visual no navegador Web, eliminando sobrecarga de contextos gráficos WebGL e garantindo rolagem extremamente suave.',
          customIcon: Icons.speed_rounded,
        ),

        // ── Correções (Bug Fixes) ───────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Ajuste Perfeito no Rodapé da Tela',
          description:
              'Eliminada a fresta visível na base da tela quando a barra de navegação está no modo fixo, garantindo encaixe 100% sólido e milimétrico.',
          customIcon: Icons.check_circle_outline_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Correção de Overflow nas Configurações',
          description:
              'Ajustado o cabeçalho expansível e botão de minimizar nas configurações para evitar aviso de overflow em telas compactas.',
          customIcon: Icons.aspect_ratio_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.5',
      buildNumber: 14,
      title: 'Menu Lateral Flutuante, Acesso Rápido a Temas & Otimizações',
      releaseDate: '27 de Outubro de 2026',
      highlight:
          'Novo botão em aba arredondada na borda do menu lateral para tablets e web, atalho direto para alternar temas (Escuro, Claro e Sépia) na barra lateral, e correções de layout.',
      items: [
        // ── Novos Recursos (Implementações) ─────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Aba Flutuante de Abertura do Menu',
          description:
              'Novo botão estilo pílula acoplado à borda do menu lateral para tablets e computadores, com animação fluida e ícone chevron indicador.',
          customIcon: Icons.menu_open_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Atalho Direto de Tema na Barra Lateral',
          description:
              'Acesso rápido com um toque à paleta de temas (Modo Escuro, Claro e Sépia) posicionado no rodapé da barra lateral.',
          customIcon: Icons.palette_outlined,
        ),

        // ── Modificações & Melhorias ─────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Cabeçalho e Logo Aperfeiçoados',
          description:
              'Exibição limpa e centralizada da logo quando o menu está recolhido, com o nome KeryxApp aparecendo com transição suave ao expandir.',
          customIcon: Icons.auto_awesome_rounded,
        ),

        // ── Correções (Bug Fixes) ───────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Detecção Confiável de Android no Navegador',
          description:
              'Corrigida a identificação de celulares Android no Chrome e navegadores web, garantindo a exibição do banner de download do APK mesmo com o modo "Para Computador" ativado.',
          customIcon: Icons.android_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Correção de Layout e Resolução Web',
          description:
              'Ajustada a geometria do avatar do perfil para evitar advertências de overflow e eliminada a dependência circular de módulos na versão Web.',
          customIcon: Icons.check_circle_outline_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.4',
      buildNumber: 13,
      title: 'Stories Agrupados, Criação Dedicada & Navegação Bíblica',
      releaseDate: '26 de Outubro de 2026',
      highlight:
          'Stories agrupados por autor com navegação contínua estilo Instagram, modal exclusivo para criar stories de 24h com versículos da Bíblia, e botão Abrir na Bíblia com rolagem direta para o versículo selecionado.',
      items: [
        // ── Novos Recursos (Implementações) ─────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Stories Agrupados por Autor',
          description:
              'Cada usuário ou canal agora aparece apenas uma vez na bandeja do topo com seu avatar e nome. Ao abrir, todos os stories do mesmo autor passam em sequência antes de avançar para o próximo autor.',
          customIcon: Icons.auto_awesome_motion_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Novo Modal Exclusivo de Criar Stories',
          description:
              'Interface dedicada para meditação bíblica de 24 horas, com seletor completo de livros e versículos da Bíblia instalada, reflexão devocional e estilos de gradiente atmosférico.',
          customIcon: Icons.add_circle_outline_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Navegação Direta ao Versículo na Leitura',
          description:
              'Ao tocar em "Abrir na Bíblia" em qualquer post ou story, a tela de leitura abre exatamente no livro e capítulo correto e rola suavemente até o versículo selecionado.',
          customIcon: Icons.menu_book_rounded,
        ),

        // ── Modificações & Melhorias ─────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Separação Clara entre Feed e Stories',
          description:
              'O formulário do Feed agora é 100% focado em postagens da comunidade (orações, reflexões e testemunhos), sem misturar com a bandeja de stories.',
          customIcon: Icons.dashboard_customize_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Avatares Universais & Correção CORS Web',
          description:
              'Avatares do Google agora carregam perfeitamente na versão Web sem bloqueios de CORS, além de gerarem iniciais com belos gradientes quando não houver foto.',
          customIcon: Icons.account_circle_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.3',
      buildNumber: 12,
      title: 'Comunidade Conectada, Tela Otimizada & Mais Segurança',
      releaseDate: '26 de Outubro de 2026',
      highlight:
          'Compartilhe pedidos de oração e testemunhos com toda a igreja em tempo real, aproveite um layout mais espaçoso e confortável no celular, e conte com downloads protegidos e autenticados.',
      items: [
        // ── Novos Recursos (Implementações) ─────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Feed Comunitário e Pedidos de Oração',
          description:
              'Compartilhe seus motivos de oração, louvores e reflexões no feed da Comunidade. Suas mensagens agora sincronizam instantaneamente para que todos os membros possam orar juntos.',
          customIcon: Icons.favorite_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Interações e Respostas no Feed',
          description:
              'Comente nas publicações, deixe mensagens de encorajamento bíblico e participe ativamente da vida comunitária da igreja.',
          customIcon: Icons.forum_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Verificação Inteligente de Atualizações',
          description:
              'O aplicativo agora confere automaticamente a autenticidade de cada nova atualização baixada, garantindo uma instalação 100% segura e confiável.',
          customIcon: Icons.verified_user_rounded,
        ),

        // ── Modificações & Melhorias ─────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Visual Mais Limpo e Espaçoso no Celular',
          description:
              'O card de Intercessão do Dia agora é compacto e pode ser fechado com um toque, liberando muito mais espaço na tela para você acompanhar as postagens e meditar na Palavra.',
          customIcon: Icons.smartphone_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Instalação Fácil no iPhone e iPad',
          description:
              'Novo guia ilustrado que mostra exatamente onde tocar no Safari para fixar o KeryxApp na sua tela inicial, com instruções sob medida para iPhone e iPad.',
          customIcon: Icons.add_to_home_screen_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.2',
      buildNumber: 11,
      title: 'IATheos Inteligente, Capas 3D & Notas em Tela Cheia',
      releaseDate: '26 de Outubro de 2026',
      highlight:
          'Grande reformulação da IA Teológica com modos de estudo especializados, novas capas 3D de livros bíblicos encadernados em couro e nova experiência de notas de atualização em tela cheia.',
      items: [
        // ── Novos Recursos (Implementações) ─────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'IATheos com Especialidades Teológicas',
          description:
              'A IA agora conta com 5 modos de pesquisa dedicados: Geral, Exegese (grego/hebraico), História & Patrística, Esboços de Pregação e Mensagens Devocionais.',
          customIcon: Icons.auto_awesome_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Mosaico 2x2 & Avatar Celestial da IA',
          description:
              'Nova interface moderna estilo ChatGPT/Perplexity com avatar iluminado em auréola dourada e cards organizados com cores temáticas por categoria.',
          customIcon: Icons.dashboard_customize_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Capas 3D em Couro com Siglas Douradas na Loja',
          description:
              'Todas as 91 Bíblias e comentários agora exibem capas de livros tridimensionais com textura de couro nobre, lombadas detalhadas, fita marcadora e siglas oficiais douradas.',
          customIcon: Icons.menu_book_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Notificações & Modal de Atualização Automática',
          description:
              'Sempre que o app for atualizado, o sistema notifica no Android e exibe uma janela comemorativa detalhando tudo o que foi implementado, modificado ou corrigido.',
          customIcon: Icons.notifications_active_rounded,
        ),

        // ── Modificações & Melhorias ─────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Remoção do Acesso Anônimo no Login',
          description:
              'O botão de entrar como convidado foi removido para assegurar sincronização completa de anotações, marcadores e compras na nuvem.',
          customIcon: Icons.security_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Performance e Renderização Otimizada na Loja',
          description:
              'Cards de categorias e itens redesenhados em Flutter nativo, reduzindo consumo de memória e dispensando imagens pesadas na listagem.',
          customIcon: Icons.speed_rounded,
        ),

        // ── Correções & Ajustes ──────────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Ajuste de Disparo de Atualização nos Dispositivos',
          description:
              'Sincronização imediata entre os endpoints de versão na Cloudflare e os aparelhos conectados.',
          customIcon: Icons.cloud_sync_rounded,
        ),
      ],
    ),
    ReleaseNoteVersion(
      versionName: '2.0.0',
      buildNumber: 9,
      title: 'Comunidade Renovada, Avatares & Acesso Aprimorado',
      releaseDate: 'Outubro de 2026',
      highlight:
          'Uma atualização especial com foco em expressão bíblica, novos avatares, molduras personalizadas e facilidade de login em qualquer aparelho.',
      items: [
        // ── Novos Recursos (Implementações) ─────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Nova Tela de Criação na Comunidade',
          description:
              'Interface dinâmica com seletor de categorias (🕊️ Reflexão, 🙏 Pedido de Oração, 📖 Versículo, ✨ Testemunho), atalhos de versículos com 1 toque e Prévia ao Vivo em tempo real antes de publicar.',
          customIcon: Icons.post_add_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Galeria de Avatares Pré-definidos',
          description:
              'Agora você pode escolher ilustrações prontas para o seu perfil organizadas em Personagens Bíblicos, Fé & Devoção e Criação, sem precisar enviar fotos pessoais da galeria.',
          customIcon: Icons.account_circle_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Molduras & Círculos Decorativos no Perfil',
          description:
              'Personalize sua foto com 8 estilos exclusivos de aros iluminados (Ouro Real, Aurora Celestial, Pentecostes, Safira, Esmeralda, Púrpura e Estelar) visíveis no perfil e na barra superior.',
          customIcon: Icons.stars_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.feature,
          title: 'Acesso com Senha para Contas Google',
          description:
              'Usuários que entram com a Conta Google agora podem cadastrar uma senha de acesso diretamente no perfil ou na recuperação de senha, permitindo entrar em aparelhos sem o Google conectado.',
          customIcon: Icons.lock_reset_rounded,
        ),

        // ── Modificações & Melhorias ─────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Visual do Card Comunidade na Tela Inicial',
          description:
              'O card da Comunidade recebeu um novo gradiente Índigo Celestial (#4F46E5 → #7C3AED) com ícone de balão de diálogo, criando contraste marcante com os recursos de estudo.',
          customIcon: Icons.palette_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Botão de Criação em Destaque & Feed Mais Fluido',
          description:
              'O botão flutuante da Comunidade deu lugar a uma pílula dourada estilizada no topo da tela, permitindo visualização de mais postagens com stories no tempo ideal.',
          customIcon: Icons.view_stream_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.improvement,
          title: 'Tela de Login Focada e Segura',
          description:
              'Interface de autenticação simplificada com destaque para o botão Google e campos de e-mail/senha, removendo opções confusas.',
          customIcon: Icons.login_rounded,
        ),

        // ── Correções & Ajustes ──────────────────────────────────────
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Correção no Reconhecimento de Senha em Outro Aparelho',
          description:
              'Resolvido o problema em que contas Google apresentavam credencial inválida ao tentar login por e-mail em um segundo dispositivo.',
          customIcon: Icons.devices_rounded,
        ),
        ReleaseNoteItem(
          category: ReleaseNoteCategory.fix,
          title: 'Estabilidade de Layout e Renderização',
          description:
              'Ajustes nos diálogos e cartões de temas bíblicos (incluindo o tema Rubi) para evitar falhas visuais ou cortes de texto.',
          customIcon: Icons.bug_report_rounded,
        ),
      ],
    ),
  ];

  /// Retorna as notas da versão mais recente cadastrada
  static ReleaseNoteVersion get latest => allVersions.first;

  /// Busca as notas de uma versão específica pelo buildNumber ou versionName
  static ReleaseNoteVersion? findByVersion({int? buildNumber, String? versionName}) {
    if (buildNumber != null) {
      final match = allVersions.where((v) => v.buildNumber == buildNumber).firstOrNull;
      if (match != null) return match;
    }
    if (versionName != null) {
      final match = allVersions.where((v) => v.versionName == versionName).firstOrNull;
      if (match != null) return match;
    }
    return null;
  }
}
