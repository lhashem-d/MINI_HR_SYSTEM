class Employee < ApplicationRecord
  belongs_to :department
  has_many :attendances, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: {with: /@/, message: "Must contain @"}
  validates :salary, numericality: { greater_than: 0 }
  
end
