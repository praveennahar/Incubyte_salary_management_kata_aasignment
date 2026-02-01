module Employees
  class Creator
    def self.build(params)
      new(params).run
    end

    def initialize(params)
      @params = params
    end

    def run
      employee = Employee.new(params)

      if employee.save
        { success: true, employee: employee }
      else
        { success: false, errors: employee.errors }
      end
    end

    private

    attr_reader :params
  end
end
