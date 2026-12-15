# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_hobbygenerator"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Random Hobby Generator API - Ruby Client"
  spec.description   = "Random Hobby Generator returns a random hobby from a curated list of 162 hobbies, optionally from one category: creative, crafts, collecting, sports, outdoors, nature, games, music, food, learning, technology, fitness, performing or social. Paid plans add a short description and whether each hobby is indoor or outdoor, its cost, whether it is done solo or in a group and how hard it is to start, plus up to 10 hobbies per call."
  spec.homepage      = "https://apiverve.com/marketplace/hobbygenerator?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/hobbygenerator-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/hobbygenerator"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
