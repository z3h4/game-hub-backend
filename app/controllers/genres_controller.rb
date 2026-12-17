# frozen_string_literal: true

class GenresController < ApplicationController
  def index
    render json: Igdb::Client.new.genres
  end

  def show
    genre = Igdb::Client.new.genre(params[:id])
    return render json: { error: "Genre not found" }, status: :not_found unless genre

    render json: genre
  end
end
