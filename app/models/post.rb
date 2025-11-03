class Post < ApplicationRecord
  belongs_to :user           # Post, bir kullanıcıya ait
  has_many :comments         # Post'un birçok yorumu var
  has_many :post_tags        # Post'un PostTag ara tablosunda birçok kaydı var
  has_many :tags, through: :post_tags # Post'un bu kayıtlar üzerinden birçok etiketi var (Çoktan-Çoğa)
end