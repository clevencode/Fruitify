import 'package:flutter/material.dart';

/// Constantes do app Frutos do Espírito.
class FrutosConstants {
  FrutosConstants._();

  /// Escala de nota: 1 a 5. Abaixo do limiar = exortação; a partir dele = fortalecimento.
  static const int limiarNotaAlta = 4;
  static const int notaMinima = 1;
  static const int notaMaxima = 5;

  static const List<String> frutos = [
    'Amor',
    'Alegria',
    'Paz',
    'Paciência',
    'Benignidade',
    'Bondade',
    'Fé',
    'Mansidão',
    'Domínio próprio',
  ];

  /// Referências de versículos por fruto: exortação (nota baixa) e fortalecimento (nota alta).
  static const List<Map<String, String>> referenciasPorFruto = [
    {'exortacao': '1 João 4:7', 'fortalecimento': 'João 15:12'},
    {'exortacao': 'Salmos 51:12', 'fortalecimento': 'Neemias 8:10'},
    {'exortacao': 'João 14:27', 'fortalecimento': 'Filipenses 4:7'},
    {'exortacao': 'Eclesiastes 7:8', 'fortalecimento': 'Tiago 1:4'},
    {'exortacao': 'Colossenses 3:12', 'fortalecimento': 'Efésios 4:32'},
    {'exortacao': '1 Tessalonicenses 5:15', 'fortalecimento': 'Gálatas 6:10'},
    {'exortacao': 'Marcos 9:24', 'fortalecimento': 'Hebreus 11:1'},
    {'exortacao': 'Tiago 1:21', 'fortalecimento': 'Mateus 5:5'},
    {'exortacao': '1 Coríntios 9:25', 'fortalecimento': '2 Timóteo 1:7'},
  ];

  /// Textos dos versículos em português (exortação e fortalecimento por fruto).
  static const List<Map<String, String>> versiculosTextoPt = [
    {
      'exortacao': 'Amados, amemos uns aos outros, pois o amor vem de Deus. Quem ama é nascido de Deus e conhece a Deus.',
      'fortalecimento': 'O meu mandamento é este: amem-se uns aos outros como eu os amei.',
    },
    {
      'exortacao': 'Restaura em mim a alegria da tua salvação e sustenta-me com um espírito pronto.',
      'fortalecimento': 'A alegria do Senhor é a nossa força.',
    },
    {
      'exortacao': 'Deixo-lhes a paz; a minha paz lhes dou. Não a dou como o mundo a dá.',
      'fortalecimento': 'E a paz de Deus, que excede todo o entendimento, guardará o coração e a mente de vocês em Cristo Jesus.',
    },
    {
      'exortacao': 'Melhor é o fim das coisas do que o seu início; melhor é o paciente do que o arrogante.',
      'fortalecimento': 'Assim a paciência tenha a sua obra perfeita, para que sejais perfeitos e completos, sem faltar em coisa alguma.',
    },
    {
      'exortacao': 'Revesti-vos, pois, como eleitos de Deus, santos e amados, de coração compassivo.',
      'fortalecimento': 'Antes, sede uns para com os outros benignos, compassivos, perdoando-vos uns aos outros.',
    },
    {
      'exortacao': 'Vede que ninguém pague a outro mal por mal; antes, segui sempre o bem.',
      'fortalecimento': 'Enquanto temos tempo, façamos o bem a todos, mas principalmente aos da família da fé.',
    },
    {
      'exortacao': 'Imediatamente o pai do menino exclamou: Creio; ajuda a minha incredulidade.',
      'fortalecimento': 'Ora, a fé é a certeza daquilo que esperamos e a prova daquilo que não vemos.',
    },
    {
      'exortacao': 'Portanto, rejeitando toda imundícia e acúmulo de maldade, recebei com mansidão a palavra em vós implantada.',
      'fortalecimento': 'Bem-aventurados os mansos, porque herdarão a terra.',
    },
    {
      'exortacao': 'Todo atleta em tudo se domina; aqueles, para alcançar uma coroa corruptível; nós, porém, a incorruptível.',
      'fortalecimento': 'Porque Deus não nos deu espírito de covardia, mas de poder, de amor e de moderação.',
    },
  ];

  /// Ícones mindfulness por fruto (ordem igual a frutos).
  static const List<IconData> iconesFrutos = [
    Icons.favorite_rounded,       // Amor
    Icons.emoji_nature_rounded,   // Alegria
    Icons.spa_rounded,            // Paz
    Icons.hourglass_top_rounded,  // Paciência
    Icons.volunteer_activism_rounded, // Benignidade
    Icons.handshake_rounded,      // Bondade
    Icons.auto_awesome_rounded,   // Fé
    Icons.psychology_rounded,     // Mansidão
    Icons.self_improvement_rounded, // Domínio próprio
  ];
}
