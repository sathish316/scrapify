# -*- encoding: utf-8 -*-
$:.push File.expand_path("../lib", __FILE__)
require "scrapify/version"

Gem::Specification.new do |s|
  s.name        = "scrapify"
  s.version     = Scrapify::VERSION
  s.authors     = ["Sathish & Shakiel"]
  s.email       = ["sathish316@gmail.com"]
  s.homepage    = "https://github.com/sathish316/scrapify"
  s.summary     = %q{ScrApify scraps static html sites to RESTlike APIs}
  s.description = %q{ScrApify scraps static html sites to RESTlike APIs}

  s.required_ruby_version = ">= 3.2"

  s.files         = `git ls-files`.split("\n")
  s.require_paths = ["lib"]

  s.add_dependency "nokogiri", ">= 1.19"
  s.add_dependency "activesupport", ">= 8.1"
  s.add_dependency "json", ">= 2.7"
end
