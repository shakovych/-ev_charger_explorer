class AmenitiesController < ApplicationController

  def index
    @amenities =
      Amenity.order(:name)
  end

  def show
    @amenity =
      Amenity.includes(:stations)
             .find(params[:id])
  end

end