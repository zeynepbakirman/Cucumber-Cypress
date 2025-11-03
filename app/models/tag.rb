class Tag < ApplicationRecord
  has_many :post_tags        # Etiketin PostTag ara tablosunda birçok kaydı var
  has_many :posts, through: :post_tags # Etiketin bu kayıtlar üzerinden birçok postu var (Çoktan-Çoğa)
end