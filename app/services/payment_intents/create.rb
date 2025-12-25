# app/services/payment_intents/create.rb
class PaymentIntents::Create
  def self.call(amount:, idempotency_key:)
    # debugger
    PaymentIntent.find_or_create_by!(idempotency_key: idempotency_key) do |pi|
        # debugger
      pi.amount = amount
      pi.mark_succeeded!
    end
  end
end
