class ApplicationController < ActionController::Base
  def authenticate_admin!
    unless current_customer&.admin?
      redirect_to root_path, alert: "Not authorized"
    end
  end
end
