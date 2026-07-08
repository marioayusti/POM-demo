# frozen_string_literal: true

class Patient < ApplicationRecord
  validates :first_name, :last_name, presence: true
  validates :mrn, presence: true, uniqueness: true
end
