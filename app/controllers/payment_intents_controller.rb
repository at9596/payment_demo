class PaymentIntentsController < ApplicationController
    protect_from_forgery except: :webhook
    def index
    end


  def create
    intent = PaymentIntents::Create.call(
      amount: params[:amount],
      idempotency_key: request.headers["Idempotency-Key"]
    )
    debugger
    render json: {
      id: intent.id,
      client_secret: intent.client_secret,
      status: intent.status
    }
  end

  def show
    intent = PaymentIntent.find(params[:id])
    render json: intent
  end

  # Fake webhook
  def webhook
    intent = PaymentIntent.find_by!(client_secret: params[:client_secret])
    intent.mark_succeeded!

    head :ok
  end
end
