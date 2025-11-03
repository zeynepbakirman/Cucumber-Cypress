class User < ApplicationRecord
  has_many :posts      # Kullanıcının birçok postu var
  has_many :comments   # Kullanıcının birçok yorumu var
end