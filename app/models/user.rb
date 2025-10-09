# app/models/user.rb

class User < ApplicationRecord
  # uidとpassが存在すること（空白でないこと）を検証する
  validates :uid, presence: true
  validates :pass, presence: true
end