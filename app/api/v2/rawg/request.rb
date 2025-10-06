module V2::Rawg
  class Request
    TOKEN = ENV["RAWG_API_KEY"] # getting env token
    BASE_URL = "https://api.rawg.io/api" # setting a base path

    def self.call(http_method:, endpoint:)
      response = RestClient::Request.execute(
        method: http_method,
        url: "#{BASE_URL}#{endpoint}?key=#{TOKEN}",
        headers: { "Content-Type" => "application/json" }
      )
      JSON.parse(response.body)
    end
  end
end
