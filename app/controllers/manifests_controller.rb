class ManifestsController < ApplicationController
  def show
    render json: {
      name: "Добрые Стартапы",
      short_name: "Стартапы",
      start_url: "/",
      display: "standalone",
      background_color: "#ffffff",
      theme_color: "#4a5568",
      icons: [
        {
          src: view_context.image_path("icon.png"),
          sizes: "512x512",
          type: "image/png"
        }
      ]
    }
  end
end
