// app/javascript/controllers/payment_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["status"]

  async pay() {
    this.statusTarget.textContent = "Processing..."

    const response = await fetch("/payment_intents", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "Idempotency-Key": crypto.randomUUID()
      },
      body: JSON.stringify({ amount: 5000 })
    })

    const data = await response.json()

    // Simulate payment provider
    setTimeout(() => {
      fetch("/payment_intents/webhook", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ client_secret: data.client_secret })
      }).then(() => {
        this.statusTarget.textContent = "Payment Successful ✅"
      })
    }, 2000)
  }
}
