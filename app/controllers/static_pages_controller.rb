class StaticPagesController < ApplicationController
  def home
    @collections = HTTParty.get("https://api.pexels.com/v1/collections?",  headers: { "Authorization" => Rails.application.credentials.dig(:pexels, :api_key) }).to_h["collections"]
    @collection = HTTParty.get("https://api.pexels.com/v1/collections/#{@collections.sample["id"]}?",  headers: { "Authorization" => Rails.application.credentials.dig(:pexels, :api_key) }).to_h
  end
end
