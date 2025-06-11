class Contact < ApplicationRecord
  belongs_to :user
  has_one :import_log

  validates :email, presence: true
  validates :name, presence: true
  validates :date_of_birth, presence: true
  validates :phone, presence: true
  validates :address, presence: true
  validates :credit_card_number, presence: true
  validates :credit_card_network, presence: true
end
