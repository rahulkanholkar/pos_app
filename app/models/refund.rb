class Refund < ApplicationRecord
  belongs_to :order
  belongs_to :order_item
  enum status: { requested: 'requested', approved: 'approved', issued: 'issued', rejected: 'rejected' }
end
