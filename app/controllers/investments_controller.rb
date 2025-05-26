class InvestmentsController < ApplicationController
  def create
    @startup = Startup.find(params[:startup_id])
    @investment = @startup.investments.new(investment_params)

    if @investment.save
      @startup.increment!(:collected_amount, @investment.amount)
      flash[:notice] = "Инвестиция успешно добавлена!"
    else
      flash[:alert] = "Ошибка: сумма должна быть больше нуля"
    end

    redirect_to startup_path(@startup)
  end

  private

  def investment_params
    params.require(:investment).permit(:amount)
  end
end
