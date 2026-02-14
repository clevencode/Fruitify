# Frutos do Espírito

Aplicativo de avaliação dos 9 frutos do Espírito (Gálatas 5:22-23). Permite refletir e atribuir uma nota de 1 a 5 a cada fruto, visualizar resultados e ler versículos de exortação ou fortalecimento em português.

**Plataformas:** Android e Web (Flutter).

---

## Funcionalidades

- **Avaliação por fruto:** Toque em um fruto no gráfico circular (Amor ao centro, demais ao redor), selecione e ajuste a nota de **1 a 5** na barra deslizante. Confirme com o botão de salvar.
- **Versículos em português:** Para o fruto selecionado, toque no chip (nome + nota) para abrir um diálogo com versículo de **exortação** (nota &lt; 4) ou **fortalecimento** (nota ≥ 4), com texto em português.
- **Resultados:** Aba com média geral e gráfico de **barras horizontais** com a nota de cada fruto (1 a 5).
- **Tema:** Aba Menu com personalização do tema: **Dia** (claro), **Noite** (escuro) ou **Sistema** (segue o dispositivo).

---

## Estrutura do projeto

```
lib/
├── main.dart                 # Ponto de entrada; inicia FrutosDoEspiritoApp
├── app/
│   └── frutos_app.dart       # MaterialApp, tema (light/dark/system), shell principal
├── core/
│   ├── app_theme.dart        # Tema simples (branco / escuro) e decorações morphism
│   └── constants.dart        # Frutos, referências, versículos em PT, ícones
├── data/
│   ├── bible_api_service.dart   # (opcional) Busca de versículos via API
│   └── historico_repository.dart
├── models/
│   └── revisao_semanal.dart
└── presentation/
    ├── charts/
    │   └── grafico_circular_amor.dart   # Gráfico circular (Amor centro + 8 frutos)
    ├── screens/
    │   ├── main_shell_screen.dart       # Navegação inferior + estado das notas
    │   ├── frutos_screen.dart           # Aba Frutos (gráfico + barra de nota)
    │   ├── resultados_screen.dart       # Aba Resultados (média + barras)
    │   ├── menu_screen.dart             # Aba Menu (tema: dia/noite/sistema)
    │   ├── radar_screen.dart            # (legado) Tela única sem bottom nav
    │   └── historico_screen.dart
    └── widgets/
        ├── morphism_box.dart            # Container com estilo morphism (blur/borda)
        ├── secao_intro.dart             # Texto "Reflita com calma"
        ├── secao_grafico.dart           # Título + gráfico circular + chip nome/nota
        ├── secao_notas.dart             # Barra 1–5 + botão salvar
        ├── linha_versiculo.dart         # Exibe versículo em PT (exortação/fortalecimento)
        ├── grafico_barras_resultados.dart # Gráfico de barras horizontais (Resultados)
        └── grafico_radar_resultados.dart  # (alternativo) Gráfico radar
```

---

## Os 9 frutos

| Fruto           | Ícone (mindfulness) |
|-----------------|----------------------|
| Amor            | `favorite_rounded`   |
| Alegria         | `emoji_nature_rounded` |
| Paz             | `spa_rounded`        |
| Paciência       | `hourglass_top_rounded` |
| Benignidade     | `volunteer_activism_rounded` |
| Bondade         | `handshake_rounded`  |
| Fé              | `auto_awesome_rounded` |
| Mansidão        | `psychology_rounded` |
| Domínio próprio | `self_improvement_rounded` |

---

## Escala de notas (1 a 5)

- **Nota mínima:** 1  
- **Nota máxima:** 5  
- **Limiar “alta”:** 4 → notas **1, 2 ou 3** exibem versículo de **exortação**; **4 ou 5** exibem versículo de **fortalecimento**.

Os versículos estão definidos em `lib/core/constants.dart` (lista `versiculosTextoPt` e `referenciasPorFruto`).

---

## Tema

- **Modo claro:** fundo branco, superfícies brancas, bordas e textos em cinza. Sem gradiente.
- **Modo escuro:** fundo e superfícies escuras (#121212, #1E1E1E).
- **Morphism:** cards e seções usam `MorphismBox` / decorações de `AppTheme` (borda suave e sombra leve).

---

## Como rodar

### Pré-requisitos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (SDK ^3.10.8)

### Comandos

```bash
# Instalar dependências
flutter pub get

# Rodar no dispositivo/emulador
flutter run

# Rodar no Chrome (Web)
flutter run -d chrome

# Gerar APK de release (Android)
flutter build apk --release
```

O APK é gerado em:  
`build/app/outputs/flutter-apk/app-release.apk`.

---

## Dependências principais

| Pacote            | Uso                    |
|-------------------|------------------------|
| `flutter`         | SDK                    |
| `shared_preferences` | Persistência (ex.: histórico) |
| `http`            | Requisições (ex.: API bíblica, se usada) |
| `fl_chart`        | Gráficos (se usado em algum módulo)     |

---

## Versão

- **Versão:** 1.0.0+1  
- **Descrição:** Frutos do Espírito – Avaliação dos 9 frutos. Android e Web.
