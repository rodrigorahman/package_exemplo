# package_exemplo

Um package Flutter simples que fornece um widget para exibir a temperatura atual.

## Instalação

Adicione este package ao seu projeto Flutter:

```yaml
dependencies:
  package_exemplo:
    path: ../package_exemplo
```

## Uso

Importe o package:

```dart
import 'package:package_exemplo/package_exemplo.dart';
```

Use o widget `TemperatureWidget`:

```dart
TemperatureWidget(
  temperature: 25.5,
  location: 'São Paulo',
  textColor: Colors.blue,
)
```

## Parâmetros

- `temperature` (obrigatório): Temperatura em graus Celsius
- `location` (opcional): Nome da cidade ou localização
- `textColor` (opcional): Cor do texto (padrão: preto)

## Exemplo

```dart
import 'package:flutter/material.dart';
import 'package:package_exemplo/package_exemplo.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: TemperatureWidget(
            temperature: 28.0,
            location: 'Rio de Janeiro',
          ),
        ),
      ),
    );
  }
}
```
