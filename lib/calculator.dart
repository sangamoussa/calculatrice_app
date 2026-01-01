import 'package:flutter/material.dart';

// DÉPLACER CalculatorScreen ICI, AVANT CalculatorScreenState
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  CalculatorScreenState createState() => CalculatorScreenState();
}

// LE RESTE DU CODE RESTE IDENTIQUE
class CalculatorScreenState extends State<CalculatorScreen> {
  /// ============================================
  /// DOCUMENTATION GÉNÉRALE :
  /// Cette application est une calculatrice mobile développée avec Flutter.
  /// Elle implémente les opérations mathématiques de base :
  /// - Addition (+)
  /// - Soustraction (-)
  /// - Multiplication (×)
  /// - Division (÷)
  /// - Modulo (%)
  /// - Gestion des nombres décimaux
  ///
  /// L'interface suit strictement la maquette fournie :
  /// - Fond noir
  /// - Texte blanc
  /// - Boutons gris foncé
  /// - Bouton = orange
  /// ============================================

  String _display = '0'; // Affichage principal (résultat)
  String _operationDisplay = ''; // Affichage de l'opération en cours
  double _firstNumber = 0;
  double _secondNumber = 0;
  String _operator = '';
  bool _shouldResetDisplay = false;
  bool _hasDecimal = false;

  /// ============================================
  /// FONCTION : _handleButtonPress
  /// RÔLE : Gère toutes les interactions avec les boutons
  /// PARAMÈTRE : buttonText - le texte du bouton pressé
  /// RETOUR : void
  /// ============================================
  void _handleButtonPress(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        _resetCalculator();
      } else if (buttonText == '.') {
        _addDecimal();
      } else if (buttonText == '=') {
        _calculateResult();
      } else if (buttonText == '%') {
        _handlePercentage();
      } else if (['+', '-', '×', '÷'].contains(buttonText)) {
        _handleOperator(buttonText);
      } else {
        _handleNumber(buttonText);
      }
    });
  }

  /// ============================================
  /// FONCTION : _resetCalculator
  /// RÔLE : Réinitialise complètement la calculatrice
  /// ============================================
  void _resetCalculator() {
    _display = '0';
    _operationDisplay = '';
    _firstNumber = 0;
    _secondNumber = 0;
    _operator = '';
    _shouldResetDisplay = false;
    _hasDecimal = false;
  }

  /// ============================================
  /// FONCTION : _handleNumber
  /// RÔLE : Gère l'ajout des chiffres à l'affichage
  /// ============================================
  void _handleNumber(String number) {
    if (_shouldResetDisplay) {
      _display = '';
      _shouldResetDisplay = false;
    }

    if (_display == '0') {
      _display = number;
    } else {
      _display += number;
    }

    // Mise à jour de l'affichage de l'opération
    _updateOperationDisplay();
  }

  /// ============================================
  /// FONCTION : _addDecimal
  /// RÔLE : Ajoute un point décimal si pas déjà présent
  /// ============================================
  void _addDecimal() {
    if (!_hasDecimal) {
      if (_shouldResetDisplay) {
        _display = '0.';
        _shouldResetDisplay = false;
      } else if (_display == '0') {
        _display = '0.';
      } else {
        _display += '.';
      }
      _hasDecimal = true;
      _updateOperationDisplay();
    }
  }

  /// ============================================
  /// FONCTION : _handleOperator
  /// RÔLE : Gère la sélection des opérateurs (+, -, ×, ÷)
  /// ============================================
  void _handleOperator(String op) {
    if (_operator.isNotEmpty && !_shouldResetDisplay) {
      _calculateResult();
    }

    _firstNumber = double.parse(_display);
    _operator = op;
    _shouldResetDisplay = true;
    _hasDecimal = false;
    
    _updateOperationDisplay();
  }

  /// ============================================
  /// FONCTION : _handlePercentage
  /// RÔLE : Implémente la fonction pourcentage/modulo
  /// CHOIX D'IMPLÉMENTATION :
  /// - Si un opérateur est sélectionné : calcule le pourcentage du premier nombre
  /// - Sinon : divise le nombre affiché par 100 (fonction pourcentage classique)
  /// Exemple : 50 + 10% = 50 + (50 × 0.10) = 55
  /// ============================================
  void _handlePercentage() {
    double currentNumber = double.parse(_display);
    
    if (_operator.isNotEmpty) {
      // Si un opérateur est sélectionné, calculer le pourcentage du premier nombre
      _secondNumber = (_firstNumber * currentNumber) / 100;
      _operationDisplay = '$_firstNumber $_operator $currentNumber%';
    } else {
      // Sinon, simple pourcentage : diviser par 100
      _display = (currentNumber / 100).toString();
      // Supprimer les zéros inutiles après la virgule
      if (_display.endsWith('.0')) {
        _display = _display.substring(0, _display.length - 2);
      }
      _operationDisplay = '$currentNumber%';
    }
    _shouldResetDisplay = true;
  }

  /// ============================================
  /// FONCTION : _calculateResult
  /// RÔLE : Calcule le résultat de l'opération en cours
  /// ============================================
  void _calculateResult() {
    if (_operator.isEmpty) return;

    _secondNumber = double.parse(_display);
    double result = 0;

    switch (_operator) {
      case '+':
        result = _firstNumber + _secondNumber;
        break;
      case '-':
        result = _firstNumber - _secondNumber;
        break;
      case '×':
        result = _firstNumber * _secondNumber;
        break;
      case '÷':
        result = _secondNumber != 0 ? _firstNumber / _secondNumber : 0;
        break;
    }

    // Formater le résultat
    _display = result.toString();
    
    // Supprimer les décimales inutiles
    if (_display.endsWith('.0')) {
      _display = _display.substring(0, _display.length - 2);
    }
    
    // Limiter la longueur pour l'affichage
    if (_display.length > 12) {
      _display = result.toStringAsExponential(6);
    }

    _operationDisplay = '$_firstNumber $_operator $_secondNumber =';
    _operator = '';
    _shouldResetDisplay = true;
    _hasDecimal = _display.contains('.');
  }

  /// ============================================
  /// FONCTION : _updateOperationDisplay
  /// RÔLE : Met à jour l'affichage de l'opération en cours
  /// ============================================
  void _updateOperationDisplay() {
    if (_operator.isNotEmpty) {
      _operationDisplay = '$_firstNumber $_operator $_display';
    } else {
      _operationDisplay = _display;
    }
  }

  /// ============================================
  /// FONCTION : _buildButton
  /// RÔLE : Crée un bouton de la calculatrice avec le style approprié
  /// ============================================
  Widget _buildButton(String text, {Color? backgroundColor, Color textColor = Colors.white, bool isDoubleWidth = false}) {
    return Expanded(
      flex: isDoubleWidth ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: GestureDetector(
          onTap: () => _handleButtonPress(text),
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              color: backgroundColor ?? const Color(0xFF333333), // Gris foncé par défaut
              borderRadius: BorderRadius.circular(40),
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 32,
                  color: textColor,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            /// ============================================
            /// ZONE D'AFFICHAGE
            /// ============================================
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Affichage de l'opération en cours (petit)
                    Text(
                      _operationDisplay,
                      style: const TextStyle(
                        fontSize: 24,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.right,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    // Affichage principal du résultat (grand)
                    Text(
                      _display,
                      style: const TextStyle(
                        fontSize: 64,
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                      ),
                      textAlign: TextAlign.right,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),

            /// ============================================
            /// CLAVIER NUMÉRIQUE
            /// ============================================
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    /// LIGNE 1 : C, +/-, %, ÷
                    Row(
                      children: [
                        _buildButton('C', backgroundColor: const Color(0xFFA5A5A5), textColor: Colors.black),
                        _buildButton('+/-', backgroundColor: const Color(0xFFA5A5A5), textColor: Colors.black),
                        _buildButton('%', backgroundColor: const Color(0xFFA5A5A5), textColor: Colors.black),
                        _buildButton('÷', backgroundColor: const Color(0xFFFF9500)),
                      ],
                    ),

                    /// LIGNE 2 : 7, 8, 9, ×
                    Row(
                      children: [
                        _buildButton('7'),
                        _buildButton('8'),
                        _buildButton('9'),
                        _buildButton('×', backgroundColor: const Color(0xFFFF9500)),
                      ],
                    ),

                    /// LIGNE 3 : 4, 5, 6, -
                    Row(
                      children: [
                        _buildButton('4'),
                        _buildButton('5'),
                        _buildButton('6'),
                        _buildButton('-', backgroundColor: const Color(0xFFFF9500)),
                      ],
                    ),

                    /// LIGNE 4 : 1, 2, 3, +
                    Row(
                      children: [
                        _buildButton('1'),
                        _buildButton('2'),
                        _buildButton('3'),
                        _buildButton('+', backgroundColor: const Color(0xFFFF9500)),
                      ],
                    ),

                    /// LIGNE 5 : 0, ., =
                    Row(
                      children: [
                        _buildButton('0', isDoubleWidth: true),
                        _buildButton('.'),
                        _buildButton('=', backgroundColor: const Color(0xFFFF9500)),
                      ],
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
}