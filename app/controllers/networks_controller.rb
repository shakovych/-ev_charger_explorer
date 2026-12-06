class NetworksController < ApplicationController

  def index
    @networks =
      Network
        .order(:name)
        .page(params[:page])
        .per(10)
  end

  def show
  @network =
    Network.includes(:stations)
           .find(params[:id])
  end

end