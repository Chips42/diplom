class ApplicationController < ActionController::Base
  def manifest
    render json: {
      name: "Dobrye Startupy",
      short_name: "Startupy",
      start_url: "/",
      display: "standalone",
      background_color: "#ffffff",
      theme_color: "#317EFB",
      icons: [
        {
          src: "/icon.png",
          type: "image/png",
          sizes: "512x512"
        }
      ]
    }
  end
end
