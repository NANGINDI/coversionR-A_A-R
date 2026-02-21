import 'dart:io';

void main() {
  bool continuer = true;

  print(" Convertisseur de Chiffres Romains ");
  print("Tapez 'q' pour quitter le programme quand vous le voulez.");

  while (continuer) {
    stdout.write("\n Entrez une valeur que vous voulez convertir : ");
    String? input = stdin.readLineSync()?.trim ().toUpperCase();

    if (input == 'Q' || input == null) {
      continuer = false;
      print("Au revoir merci d'avoir utilise notre programme de cobnversion !");
      break;
    }

    // Détection du type d'entrée Nombre ou Lettres
    int? nombreArabe = int.tryParse(input);

    if (nombreArabe != null) {

      // Conversion Arabe vers Romain
      print("Résultat Romain : ${ARABEversROMAIN(nombreArabe)}");
    } else {

      // Conversion Romain vers Arabe
      try {
        int resultat = ROMAINversARABE(input);
        print("Résultat Arabe : $resultat");
      } catch (e) {
        print("Erreur : Entrée invalide.");
      }
    }
  }
}

/// Convertit un entier en chiffres romains
String ARABEversROMAIN(int nombre) {
  if (nombre <= 0) return "Invalide";

  final Map<int, String> table = {
    1000: "M", 900: "CM", 500: "D", 400: "CD",
    100: "C", 90: "XC", 50: "L", 40: "XL",
    10: "X", 9: "IX", 5: "V", 4: "IV", 1: "I"
  };

  String resultat = "";
    
  table.forEach((valeur, symbole) {
    while (nombre >= valeur) {
      resultat += symbole;
      nombre -= valeur;
    }
  });

  return resultat;
}

/// Convertit une chaîne romaine en entier
int ROMAINversARABE(String romain) {
  final Map<String, int> table = {
    'I': 1, 'V': 5, 'X': 10, 'L': 50,
    'C': 100, 'D': 500, 'M': 1000
  };

  int total = 0;
  int valeurPrecedente = 0;

  // On parcourt de droite à gauche pour gérer les soustractions (ex: IV)
  for (int i = romain.length - 1; i >= 0; i--) {
    int valeurActuelle = table[romain[i]] ?? 0;

    if (valeurActuelle < valeurPrecedente) {
      total -= valeurActuelle;
    } else {
      total += valeurActuelle;
    }
    valeurPrecedente = valeurActuelle;
  }

  return total;
}