class StaticPagesController < ApplicationController
  def home
    client = PexelsClient.new

    @collections = client.collections.to_h["collections"]
    @collection = client.collection(@collections.sample["id"]).to_h
  end
end
