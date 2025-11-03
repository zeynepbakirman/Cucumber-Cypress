class Comment < ApplicationRecord
  belongs_to :post     # Yorum, bir posta ait
  belongs_to :user     # Yorum, bir kullanıcıya ait
end