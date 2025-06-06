class InvoicesController < ApplicationController
  before_action :set_invoice, only: [ :show, :update, :destroy ]

  def index
    @invoices = Invoice.all
    render json: @invoices
  end

  def show
    render json: @invoice
  end

  def create
    begin
      @invoice = Invoice.new(invoice_params)
      if @invoice.save
        render json: @invoice, status: :created
      else
        render json: { errors: @invoice.errors.full_messages }, status: :unprocessable_entity
      end
    rescue ArgumentError => e
      if e.message.include?("is not a valid status")
        render json: { errors: [ "Status is not valid" ] }, status: :unprocessable_entity
      else
        raise
      end
    end
  end

  def update
    begin
      if @invoice.update(invoice_params)
        render json: @invoice
      else
        render json: { errors: @invoice.errors.full_messages }, status: :unprocessable_entity
      end
    rescue ArgumentError => e
      if e.message.include?("is not a valid status")
        render json: { errors: [ "Status is not valid" ] }, status: :unprocessable_entity
      else
        raise
      end
    end
  end

  def destroy
    @invoice.destroy
    head :no_content
  end

  private

  def set_invoice
    @invoice = Invoice.find(params[:id])
  end

  def invoice_params
    params.require(:invoice).permit(:invoice_number, :generated_on, :status, :customer_id, :total_price)
  end
end
