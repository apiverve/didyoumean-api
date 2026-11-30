# Did You Mean API - PHP Package

Did You Mean suggests spelling corrections for misspelled search queries and phrases. Pass any text to receive the corrected query first, then up to two close alternatives; a correctly spelled query comes back as itself.

## Installation

Install via Composer:

```bash
composer require apiverve/didyoumean
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Didyoumean\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute(['query' => 'recieve teh pakage']);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Didyoumean\Client;
use APIVerve\Didyoumean\Exceptions\APIException;
use APIVerve\Didyoumean\Exceptions\ValidationException;

try {
    $response = $client->execute(['query' => 'recieve teh pakage']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/didyoumean?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/didyoumean?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/didyoumean?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
