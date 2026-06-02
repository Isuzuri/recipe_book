module ErrorHandler
  extend ActiveSupport::Concern
  
  included do
    rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
    rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
  end

  private

  def record_not_found(exception)
    render json: {error: {code: 404, message: exception.message}}, status: :not_found
  end

  def user_not_authorized(exception)
    render json: {error: {code: 403, message: exception.message}}, status: :forbidden
  end
end