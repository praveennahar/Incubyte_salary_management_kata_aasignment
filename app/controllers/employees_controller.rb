class EmployeesController < ApplicationController
  before_action :set_employee, only: [:show, :update, :destroy, :salary]

  def create
    result = Employees::Creator.build(employee_params)

    if result[:success]
      render json: result[:employee], status: :created
    else
      render json: result[:errors], status: :unprocessable_entity
    end
  end
  
  def show
    render json: @employee, status: :ok
  end

  def index
    employees = Employee.all
    render json: employees, status: :ok
  end

  def update
    if @employee.update(employee_params)
      render json: @employee, status: :ok
    else
      render json: @employee.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @employee.destroy
    head :no_content
  end

  def salary
    result = Employees::SalaryCalculator.calculate(@employee)
    render json: result, status: :ok
  end

  private

  def set_employee
    @employee = Employee.find(params[:id])
  end

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
