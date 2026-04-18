class User < ApplicationRecord
    has_many :posts, foreign_key: "user_id",
                            class_name: "Post",
                            dependent: :destroy

  validates :name,  presence: true
  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i,
                              message: "must be a valid email" }
end
