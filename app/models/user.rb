class User < ApplicationRecord
  has_many :books, dependent: :destroy
  has_many :comments, dependent: :destroy

  # validations here if needed
end


