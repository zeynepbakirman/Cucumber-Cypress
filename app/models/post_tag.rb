class PostTag < ApplicationRecord
  belongs_to :post     # Kayıt bir posta ait
  belongs_to :tag      # Kayıt bir etikete ait
end