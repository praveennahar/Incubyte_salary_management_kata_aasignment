module Employees
  class SalaryAnalytics
    def self.generate
      new.generate
    end

    def generate
      {
        by_country: calculate_by_country,
        by_job_title: calculate_by_job_title
      }
    end

    private

    def calculate_by_country
      Employee.group(:country).select(
        "country",
        "MIN(salary) as min_salary",
        "MAX(salary) as max_salary",
        "AVG(salary) as avg_salary"
      ).each_with_object({}) do |record, hash|
        hash[record.country] = {
          "min" => record.min_salary.to_s,
          "max" => record.max_salary.to_s,
          "avg" => record.avg_salary.to_s
        }
      end
    end

    def calculate_by_job_title
      Employee.group(:job_title).select(
        "job_title",
        "AVG(salary) as avg_salary"
      ).each_with_object({}) do |record, hash|
        hash[record.job_title] = {
          "avg" => record.avg_salary.to_s
        }
      end
    end
  end
end
