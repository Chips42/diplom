class StartupsController < ApplicationController
  # Показывает все стартапы
  def index
    @startups = Startup.limit(20)
  end

  # Показывает конкретный стартап
  def show
    @startup = Startup.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "Стартап не найден"
    redirect_to startups_path
  end

  # Инициализация нового стартапа
  def new
    @startup = Startup.new
  end

  # Создание нового стартапа
  def create
    @startup = Startup.new(startup_params)
    if @startup.save
      flash[:notice] = "Стартап успешно создан"
      redirect_to @startup
    else
      render :new
    end
  end

  private

  # Разрешаем параметры для создания стартапа
  def startup_params
    params.require(:startup).permit(:title, :description, :goal)
  end
end
