class DashboardController < ApplicationController
  skip_before_action :authorize_action!

  def index
    @companies_count  = Company.count
    @stores_count     = Store.count
    @alert_types_count = AlertType.count
    @alerts_count     = Alert.count
  end
end
