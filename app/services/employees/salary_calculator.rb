module Employees
  class SalaryCalculator
    def self.calculate(employee)
      new(employee).calculate
    end

    def initialize(employee)
      @employee = employee
    end

    def calculate
      gross_salary = @employee.salary
      
      tax_percentage = case @employee.country
                       when 'India' then 0.10
                       when 'United States' then 0.12
                       else 0.0
                       end

      deductions = gross_salary * tax_percentage
      net_salary = gross_salary - deductions

      {
        gross_salary: gross_salary,
        deductions: deductions,
        net_salary: net_salary
      }
    end
  end
end
