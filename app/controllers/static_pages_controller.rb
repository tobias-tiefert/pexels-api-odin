class StaticPagesController < ApplicationController
  def home
    @client = PexelsClient.new

    # @collections = @client.collections.to_h["collections"]
    @collections = Array.new
    @client.collections.to_h["collections"].each do |collection|
      @collections << [ collection["title"], collection["id"] ]
    end
    if params[:collection].present?
      @collection = @client.collection(params[:collection]).to_h
    else
      @collection = @client.collection(@collections.first[1]).to_h
    end
  end
end
