class StationsController < ApplicationController

  def index
    @stations =
      Station
        .includes(:network)
        .order(:name)
        .page(params[:page])
        .per(20)
  end

  def show
    @station = Station.find(params[:id])
  end

end
