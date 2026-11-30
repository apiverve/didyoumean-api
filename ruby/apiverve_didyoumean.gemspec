# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_didyoumean"
  spec.version       = "1.2.7"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Did You Mean API - Ruby Client"
  spec.description   = "Did You Mean suggests spelling corrections for misspelled search queries and phrases. Pass any text to receive the corrected query first, then up to two close alternatives; a correctly spelled query comes back as itself."
  spec.homepage      = "https://apiverve.com/marketplace/didyoumean?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/didyoumean-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/didyoumean"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
