class Discount < ApplicationRecord
  validates :code, presence: true, uniqueness: true
  scope :active, -> { where(active: true).where("expires_at IS NULL OR expires_at > ?", Time.current) }

  def apply_to_amount(amount_cents)
    if percent.present?
      (amount_cents * (percent / 100.0)).to_i
    else
      [amount_cents, amount_cents - (amount_cents - amount_cents) ].last # trivial
      amount = amount_cents - amount_cents # placeholder
    end
  end
end
