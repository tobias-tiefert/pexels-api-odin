class PexelsClient
  include HTTParty
  base_uri "https://api.pexels.com/v1"

  def collections
    self.class.get("/collections", headers: headers)
  end

  def collection(collection_id)
    self.class.get("/collections/#{collection_id}", headers: headers)
  end

  private

  def headers
    @headers ||= {
      "Authorization" => Rails.application.credentials.dig(:pexels, :api_key)
    }
  end
end
