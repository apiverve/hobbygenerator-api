# Random Hobby Generator API - Ruby Gem

Random Hobby Generator returns a random hobby from a curated list of 162 hobbies, optionally from one category: creative, crafts, collecting, sports, outdoors, nature, games, music, food, learning, technology, fitness, performing or social. Paid plans add a short description and whether each hobby is indoor or outdoor, its cost, whether it is done solo or in a group and how hard it is to start, plus up to 10 hobbies per call.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_hobbygenerator'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_hobbygenerator
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_hobbygenerator'

# Initialize the client
client = APIVerve::Hobbygenerator::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  category: "crafts",
  count: 1
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ category: "crafts", count: 1 })
  puts response["data"]
rescue APIVerve::Hobbygenerator::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Hobbygenerator::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Hobbygenerator::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/hobbygenerator?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/hobbygenerator?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/hobbygenerator?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
