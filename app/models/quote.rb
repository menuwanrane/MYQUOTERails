class Quote < ApplicationRecord
  
  belongs_to :user
  belongs_to :philosopher, optional:true

  has_many :quote_categories, dependent: :destroy
  has_many :categories, through: :quote_categories

  accepts_nested_attributes_for :quote_categories, allow_destroy: true
  accepts_nested_attributes_for :philosopher
  
  validates :quote_text, presence: true
  validates :quote_categories, presence: true
end
