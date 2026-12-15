# Random Hobby Generator API - Dart/Flutter Client

Random Hobby Generator returns a random hobby from a curated list of 162 hobbies, optionally from one category: creative, crafts, collecting, sports, outdoors, nature, games, music, food, learning, technology, fitness, performing or social. Paid plans add a short description and whether each hobby is indoor or outdoor, its cost, whether it is done solo or in a group and how hard it is to start, plus up to 10 hobbies per call.

[![pub package](https://img.shields.io/pub/v/apiverve_hobbygenerator.svg)](https://pub.dev/packages/apiverve_hobbygenerator)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Random Hobby Generator API](https://apiverve.com/marketplace/hobbygenerator?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_hobbygenerator: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_hobbygenerator/apiverve_hobbygenerator.dart';

void main() async {
  final client = HobbygeneratorClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'category': 'crafts',
      'count': 1
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "category": "crafts",
    "count": 1,
    "hobbies": [
      {
        "id": "hb_5gy3x3qk",
        "name": "Wood carving",
        "category": "crafts",
        "description": "Shaping figures, spoons and reliefs from a block of wood with knives and gouges.",
        "setting": "indoor",
        "cost": "low",
        "social": "solo",
        "difficulty": "moderate"
      }
    ]
  }
}
```

## API Reference

- **API Home:** [Random Hobby Generator API](https://apiverve.com/marketplace/hobbygenerator?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/hobbygenerator](https://docs.apiverve.com/ref/hobbygenerator?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
