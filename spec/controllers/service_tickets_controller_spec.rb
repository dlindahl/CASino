require 'spec_helper'

describe CASino::ServiceTicketsController do
  before { @routes = CASino::Engine.routes }

  describe 'GET "validate"' do
    let(:params) { { service: 'https://www.example.com/' } }
    it 'calls the process method of the LegacyValidator' do
      processor = double('processor')
      CASino::LegacyValidatorProcessor.should_receive(:new).and_return(processor)
      processor.should_receive(:process) do |params|
        params.should == controller.params
        controller.render nothing: true
      end
      get :validate, params
    end
  end

  describe 'GET "serviceValidate"' do
    let(:params) { { service: 'https://www.example.com/' } }
    it 'calls the process method of the LegacyValidator' do
      processor = double('processor')
      CASino::ServiceTicketValidatorProcessor.should_receive(:new).and_return(processor)
      processor.should_receive(:process) do |params|
        params.should == controller.params
        controller.render nothing: true
      end
      get :service_validate, params
    end
  end
end
