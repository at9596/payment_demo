# app/models/payment_intent.rb
class PaymentIntent < ApplicationRecord
  STATUSES = %w[created processing succeeded failed]

  validates :amount, presence: true
  validates :status, inclusion: { in: STATUSES }

  before_create :generate_client_secret

  def mark_processing!
    update!(status: "processing")
  end

  def mark_succeeded!
    update!(status: "succeeded")
  end

  def mark_failed!
    update!(status: "failed")
  end

  private

  def generate_client_secret
    self.client_secret = SecureRandom.hex(16)
  end
end
