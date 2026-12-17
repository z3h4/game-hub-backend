class ApplicationController < ActionController::API
  rescue_from Igdb::Client::ApiError do |e|
    status = case e.status
             when 400 then :bad_request
             when 429 then :too_many_requests
             else :bad_gateway
             end
    render json: { error: e.message }, status: status
  end

  rescue_from Igdb::TokenManager::AuthError do |e|
    Rails.logger.error(e.message)
    render json: { error: "Could not authenticate with IGDB" }, status: :bad_gateway
  end
end
