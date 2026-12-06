class ChargerTypesController < ApplicationController

  def index
    @charger_types =
      ChargerType
        .order(:name)
  end

  def show
    @charger_type =
      ChargerType.includes(:stations)
                 .find(params[:id])
  end

end