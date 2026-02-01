class EmployeesController < ApplicationController
  def create
    result = Employees::Creator.build(employee_params)

    if result[:success]
      render json: result[:employee], status: :created
    else
      render json: result[:errors], status: :unprocessable_entity
    end
  end

  private

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
