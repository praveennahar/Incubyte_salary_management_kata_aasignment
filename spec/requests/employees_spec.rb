require 'rails_helper'

RSpec.describe 'Employees', type: :request do
  describe 'POST /employees' do
    let(:valid_attributes) do
      {
        full_name: 'John Doe',
        job_title: 'Software Engineer',
        country: 'USA',
        salary: 100_000
      }
    end

    context 'with valid parameters' do
      it 'creates a new Employee' do
        post '/employees', params: { employee: valid_attributes }
        
        expect(response).to have_http_status(:created)
        
        json_response = JSON.parse(response.body)
        expect(json_response['full_name']).to eq('John Doe')
        expect(json_response['job_title']).to eq('Software Engineer')
        expect(json_response['country']).to eq('USA')
        expect(json_response['salary']).to eq('100000.0')
      end
    end
  end
end
