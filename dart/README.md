# Did You Mean API - Dart/Flutter Client

Did You Mean suggests spelling corrections for misspelled search queries and phrases. Pass any text to receive the corrected query first, then up to two close alternatives; a correctly spelled query comes back as itself.

[![pub package](https://img.shields.io/pub/v/apiverve_didyoumean.svg)](https://pub.dev/packages/apiverve_didyoumean)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Did You Mean API](https://apiverve.com/marketplace/didyoumean?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_didyoumean: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_didyoumean/apiverve_didyoumean.dart';

void main() async {
  final client = DidyoumeanClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'query': 'recieve teh pakage'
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
    "query": "recieve teh pakage",
    "didYouMean": [
      "receive the package",
      "relieve the package",
      "receive the packages"
    ]
  }
}
```

## API Reference

- **API Home:** [Did You Mean API](https://apiverve.com/marketplace/didyoumean?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/didyoumean](https://docs.apiverve.com/ref/didyoumean?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
