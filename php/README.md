# Random Hobby Generator API - PHP Package

Random Hobby Generator returns a random hobby from a curated list of 162 hobbies, optionally from one category: creative, crafts, collecting, sports, outdoors, nature, games, music, food, learning, technology, fitness, performing or social. Paid plans add a short description and whether each hobby is indoor or outdoor, its cost, whether it is done solo or in a group and how hard it is to start, plus up to 10 hobbies per call.

## Installation

Install via Composer:

```bash
composer require apiverve/hobbygenerator
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Hobbygenerator\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'category' => 'crafts',
    'count' => 1
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Hobbygenerator\Client;
use APIVerve\Hobbygenerator\Exceptions\APIException;
use APIVerve\Hobbygenerator\Exceptions\ValidationException;

try {
    $response = $client->execute(['category' => 'crafts', 'count' => 1]);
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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/hobbygenerator?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/hobbygenerator?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/hobbygenerator?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
