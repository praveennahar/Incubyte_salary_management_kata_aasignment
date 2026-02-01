require 'rails_helper'

RSpec.describe 'SalaryMetrics', type: :request do
  describe 'GET /salary_metrics' do
    let!(:emp1) { create(:employee, country: 'India', job_title: 'Engineer', salary: 50_000) }
    let!(:emp2) { create(:employee, country: 'India', job_title: 'Manager', salary: 100_000) }
    let!(:emp3) { create(:employee, country: 'US', job_title: 'Engineer', salary: 200_000) }

    it 'returns salary statistics by country' do
      get '/salary_metrics'

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)

      india_stats = json['by_country']['India']
      expect(india_stats['min']).to eq('50000')
      expect(india_stats['max']).to eq('100000')
      expect(india_stats['avg']).to eq('75000.0')

      us_stats = json['by_country']['US']
      expect(us_stats['min']).to eq('200000')
      expect(us_stats['max']).to eq('200000')
      expect(us_stats['avg']).to eq('200000.0')
    end

    it 'returns average salary by job title' do
      get '/salary_metrics'

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)

      expect(json['by_job_title']['Engineer']['avg']).to eq('125000.0')
      expect(json['by_job_title']['Manager']['avg']).to eq('100000.0')
    end
  end
end
