# Namespace for vendor-specific earnings row parsers.
module EarningsParsers
	# Chooses the parser implementation based on employer name.
	Class ParserFactory
		def self.build(employer)
			case employer.name
			when "Acme"
				AcmeParser.new
			when "BetaCo"
				BetaCoParser.new
			else
				raise ArgumentError, "No parser configure for #{employer.name}"
			end
		end
	end
end