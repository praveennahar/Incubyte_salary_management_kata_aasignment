require 'rails_helper'

RSpec.describe Employees::SalaryCalculator do
  describe '.calculate' do
    context 'when employee is from India' do
      let(:employee) { build(:employee, country: 'India', salary: 100_000) }

      it 'deducts 10% tax' do
        result = described_class.calculate(employee)
        
        expect(result[:gross_salary]).to eq(100_000)
        expect(result[:deductions]).to eq(10_000)
        expect(result[:net_salary]).to eq(90_000)
      end
    end

    context 'when employee is from United States' do
      let(:employee) { build(:employee, country: 'United States', salary: 100_000) }

      it 'deducts 12% tax' do
        result = described_class.calculate(employee)
        
        expect(result[:gross_salary]).to eq(100_000)
        expect(result[:deductions]).to eq(12_000)
        expect(result[:net_salary]).to eq(88_000)
      end
    end

    context 'when employee is from other country' do
      let(:employee) { build(:employee, country: 'Germany', salary: 100_000) }

      it 'deducts 0% tax' do
        result = described_class.calculate(employee)
        
        expect(result[:gross_salary]).to eq(100_000)
        expect(result[:deductions]).to eq(0)
        expect(result[:net_salary]).to eq(100_000)
      end
    end
  end
end
