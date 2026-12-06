class StationsController < ApplicationController

  def index

  @stations =
    Station.includes(:network)

  # --------------------
  # Keyword Search
  # --------------------

  if params[:search].present?

    keyword =
      "%#{params[:search]}%"

    @stations =
      @stations.where(
        "stations.name LIKE ? OR
         stations.city LIKE ? OR
         stations.province LIKE ?",
        keyword,
        keyword,
        keyword
      )

  end

  # --------------------
  # Province Filter
  # --------------------

  if params[:province].present?

    @stations =
      @stations.where(
        province: params[:province]
      )

  end

  # --------------------
  # Network Filter
  # --------------------

  if params[:network_id].present?

    @stations =
      @stations.where(
        network_id: params[:network_id]
      )

  end

  @stations =
    @stations
      .order(:name)
      .page(params[:page])
      .per(20)

  @provinces =
    Station.distinct
           .order(:province)
           .pluck(:province)

  @networks =
    Network.order(:name)

end

  def show
  @station = Station.includes(
    :network,
    :charger_types,
    :amenities,
    :reviews
  ).find(params[:id])
end

end
