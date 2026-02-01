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

  describe 'GET /employees/:id' do
    context 'when employee exists' do
      let!(:employee) { create(:employee) }

      it 'returns the employee' do
        get "/employees/#{employee.id}"
        
        expect(response).to have_http_status(:ok)
        
        json_response = JSON.parse(response.body)
        expect(json_response['id']).to eq(employee.id)
        expect(json_response['full_name']).to eq(employee.full_name)
        expect(json_response['job_title']).to eq(employee.job_title)
        expect(json_response['country']).to eq(employee.country)
        # Decimal is serialised as string in JSON by default in Rails
        expect(json_response['salary']).to eq(employee.salary.to_s) 
      end
    end

    context 'when employee does not exist' do
      it 'returns not found' do
        get '/employees/999999'
        expect(response).to have_http_status(:not_found)
      end
    end
  end

  describe 'GET /employees' do
    let!(:employee1) { create(:employee) }
    let!(:employee2) { create(:employee) }

    it 'returns a list of employees' do
      get '/employees'
      
      expect(response).to have_http_status(:ok)
      
      json_response = JSON.parse(response.body)
      expect(json_response).to be_an(Array)
      expect(json_response.length).to eq(2)
      
      expect(json_response.map { |e| e['id'] }).to contain_exactly(employee1.id, employee2.id)
      expect(json_response.map { |e| e['full_name'] }).to contain_exactly(employee1.full_name, employee2.full_name)
    end
  end

  describe 'PUT /employees/:id' do
    let!(:employee) { create(:employee) }
    let(:new_attributes) { { salary: 120_000, job_title: 'Senior Engineer' } }

    it 'updates the employee' do
      put "/employees/#{employee.id}", params: { employee: new_attributes }
      
      expect(response).to have_http_status(:ok)
      
      employee.reload
      expect(employee.salary).to eq(120_000)
      expect(employee.job_title).to eq('Senior Engineer')
    end
  end

  describe 'DELETE /employees/:id' do
    let!(:employee) { create(:employee) }

    it 'deletes the employee' do
      expect {
        delete "/employees/#{employee.id}"
      }.to change(Employee, :count).by(-1)

      expect(response).to have_http_status(:no_content)
    end
  end

  describe 'GET /employees/:id/salary' do
    context 'when employee is from India' do
      let!(:employee) { create(:employee, country: 'India', salary: 100_000) }

      it 'deducts 10% tax' do
        get "/employees/#{employee.id}/salary"

        expect(response).to have_http_status(:ok)
        json_response = JSON.parse(response.body)
        expect(json_response['gross_salary']).to eq('100000.0')
        expect(json_response['deductions']).to eq('10000.0')
        expect(json_response['net_salary']).to eq('90000.0')
      end
    end

    context 'when employee is from United States' do
      let!(:employee) { create(:employee, country: 'United States', salary: 100_000) }

      it 'deducts 12% tax' do
        get "/employees/#{employee.id}/salary"

        expect(response).to have_http_status(:ok)
        json_response = JSON.parse(response.body)
        expect(json_response['gross_salary']).to eq('100000.0')
        expect(json_response['deductions']).to eq('12000.0')
        expect(json_response['net_salary']).to eq('88000.0')
      end
    end

    context 'when employee is from other country' do
      let!(:employee) { create(:employee, country: 'Germany', salary: 100_000) }

      it 'deducts 0% tax' do
        get "/employees/#{employee.id}/salary"

        expect(response).to have_http_status(:ok)
        json_response = JSON.parse(response.body)
        expect(json_response['gross_salary']).to eq('100000.0')
        expect(json_response['deductions']).to eq('0.0')
        expect(json_response['net_salary']).to eq('100000.0')
      end
    end
  end
end
