class CreatePaymentIntents < ActiveRecord::Migration[8.1]
  def change
    create_table :payment_intents do |t|
      t.integer :amount
      t.string :currency
      t.string :status
      t.string :client_secret
      t.string :idempotency_key

      t.timestamps
    end
  end
end
