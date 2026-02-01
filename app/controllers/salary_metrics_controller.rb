class SalaryMetricsController < ApplicationController
  def index
    result = Employees::SalaryAnalytics.generate
    render json: result, status: :ok
  end
end
