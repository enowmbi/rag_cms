require_relative "lib/rag_cms/version"

Gem::Specification.new do |spec|
  spec.name        = "rag_cms"
  spec.version     = RagCms::VERSION
  spec.authors     = [ "Enow Mbi" ]
  spec.email       = [ "benowmbi@yahoo.com" ]
  spec.homepage    = "https://github.com/enowmbi/rag_cms"
  spec.summary     = "Simple RAG enabled Content Management System(CMS)."
  spec.description = "Simple RAG-enabled Content Management System(CMS) which allows users to add and query content using LLMs."
  spec.license     = "MIT"

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  spec.metadata["allowed_push_host"] = "https://rubygems.org" # Set to 'http://mygemserver.com'"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md", "CHANGELOG.md"]
  end

  spec.add_dependency "rails", ">= 8.0.3"
  spec.add_dependency "langchainrb", "~> 0.19.5"
  spec.add_dependency "ollama-ai", "~> 1.3"
  spec.add_dependency "matrix", "~> 0.4.3"
  spec.add_dependency "neighbor", "~> 0.6.0"
  spec.add_dependency "sqlite-vec", "~> 0.1.6"

  spec.add_development_dependency "rspec-rails", "~> 8.0.2"
  spec.add_development_dependency "factory_bot_rails", "~> 6.5.1"
  spec.add_development_dependency "shoulda-matchers", "~> 6.5.0"
  spec.add_development_dependency "simplecov", "~> 0.22.0"
  spec.add_development_dependency "annotate"
end
