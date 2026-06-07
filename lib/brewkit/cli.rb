# frozen_string_literal: true

require "thor"

require_relative "convert"

module Brewkit
  class Cli < Thor
    map "-v" => :version

    desc "abv", "Calculates ABV using Specific Gravity"
    def abv
      og = ask("Enter Original Gravity:", :green).to_f
      fg = ask("Enter Final Gravity:", :green).to_f
      abv = (og - fg) * 131.25
      say("#{set_color("Alcohol by Volume:", :green)} #{abv.round(2)}%")
    end

    desc "convert SUBCOMMAND", "Make various conversions"
    subcommand "convert", Convert

    desc "version", "Prints the BrewKit CLI version"
    def version
      say "BrewKit CLI #{Brewkit::VERSION}"
    end
  end
end
