# Spam Detector API - Dart/Flutter Client

Spam Detector is a spam detection API that evaluates text submissions to determine whether content is likely spam. Pass a message body and an optional sender email to check for spam patterns, with paid plans adding IP blocklist and disposable email checks.

[![pub package](https://img.shields.io/pub/v/apiverve_spamdetector.svg)](https://pub.dev/packages/apiverve_spamdetector)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Spam Detector API](https://apiverve.com/marketplace/spamdetector?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_spamdetector: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_spamdetector/apiverve_spamdetector.dart';

void main() async {
  final client = SpamdetectorClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'text': 'Can you please spare some change?! Desperate!!! Send cash',
      'email': 'bankers@fre.323hotlain.net',
      'ip': '122.180.184.182'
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
    "likelySpam": true,
    "isDisposableEmail": false,
    "isIPBlacklisted": false,
    "ipDetails": {
      "country": "IN",
      "region": "DL"
    },
    "parsed": true
  }
}
```

## API Reference

- **API Home:** [Spam Detector API](https://apiverve.com/marketplace/spamdetector?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/spamdetector](https://docs.apiverve.com/ref/spamdetector?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
