# Represents a company that employs workers and owns their records.
class Employer < ApplicationRecord
	has_many :employees, dependent: :destroy

	validates :name, presence: true
end