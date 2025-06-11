class ImportLog < ApplicationRecord
  belongs_to :contact, optional: true
end
