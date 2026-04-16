# Namespace for vendor-specific earnings row parsers.
module EarningsParsers
	# Parses Acme CSV row fields into normalized earning attributes.
	class AcmeParser
		def parse(row)
			{
				external_ref: row.fetch("EmployeeNumber"),
				earning_date: Date.strptime(row.fetch("CheckDate"), "%m/%d/%Y"),
				amount: row.fetch("Amount").delete("$,").to_d
			}
		end
	end
end