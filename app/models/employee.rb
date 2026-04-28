# frozen_string_literal: true

# Represents an employee belonging to an employer.
class Employee < ApplicationRecord
  belongs_to :employer
  has_many :earnings

  validates :name, :external_ref, presence: true
  validates :external_ref, uniqueness: { scope: :employer_id}
end
