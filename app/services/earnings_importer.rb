# frozen_string_literal: true

require 'csv'

# Imports earnings rows from a CSV file for a single employer.
class EarningsImporter
  def initialize(employer, file_path)
    @employer = employer
    @file_path = file_path
  end

  def call
    parser = EarningsParsers::ParserFactory.build(@employer)
    CSV.foreach(@file_path, headers: true) do |row|
      parsed = parser.parse(row.to_h)
      employee = @employer.employees.find_by(external_ref: parsed[:external_ref])

      Earning.create!(
        employee: employee,
        earning_date: parsed[:earning_date],
        amount: parsed[:amount]
      )
    end
  end
end
