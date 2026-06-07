# frozen_string_literal: true

require "thor"

module Brewkit
  class Convert < Thor
    desc "brix", "Calculate Specific Gravity from Brix"
    def brix
      sg = ask("Enter Specific Gravity:", :green).to_f
      brix = (((((182.4601 * sg) - 775.6821) * sg) + 1262.7794) * sg) - 669.5622
      say("#{set_color("Brix:", :green)} #{brix.round(1)}")
    end

    desc "sg", "Calculate Brix from Specific Gravity"
    def sg
      brix = ask("Enter Brix:", :green).to_f
      sg = (brix / (258.6 - ((brix / 258.2) * 227.1))) + 1
      say("#{set_color("Specific Gravity:", :green)} #{sg.round(3)}")
    end
  end
end
