class EmployeesController < ApplicationController
  def create
    result = Employees::Creator.build(employee_params)

    if result[:success]
      render json: result[:employee], status: :created
    else
      render json: result[:errors], status: :unprocessable_entity
    end
  end
  
  def show
    employee = Employee.find(params[:id])
    render json: employee, status: :ok
  end

  def index
    employees = Employee.all
    render json: employees, status: :ok
  end

  def update
    employee = Employee.find(params[:id])
    if employee.update(employee_params)
      render json: employee, status: :ok
    else
      render json: employee.errors, status: :unprocessable_entity
    end
  end

  private

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
