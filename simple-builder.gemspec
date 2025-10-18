Gem::Specification.new do |gem|
  gem.name          = 'simple-builder'
  gem.version       = '0.3'
  gem.licenses      = ['MIT']
  gem.authors       = 'John Labovitz'
  gem.email         = 'johnl@johnlabovitz.com'
  gem.summary       = %q{Simple HTML builder}
  gem.description   = %q{Simple HTML builder.}
  gem.homepage      = 'https://github.com/jslabovitz/simple-builder.git'

  gem.files         = `git ls-files`.split($/)
  gem.executables   = gem.files.grep(%r{^bin/}).map{ |f| File.basename(f) }
  gem.test_files    = gem.files.grep(%r{^(test|spec|features)/})
  gem.require_paths = ['lib']

  gem.add_dependency 'nokogiri', '~> 1.18'
  gem.add_dependency 'rubypants', '~> 0.7'

  gem.add_development_dependency 'minitest', '~> 5.26'
  gem.add_development_dependency 'minitest-power_assert', '~> 0.3'
  gem.add_development_dependency 'rake', '~> 13.3'
  gem.add_development_dependency 'simple-rake-tasks', '~> 0.1'
end