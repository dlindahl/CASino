require 'spec_helper'

describe CASino::ProxyTicketsController do
  before { @routes = CASino::Engine.routes }

  describe 'GET "serviceValidate"' do
    let(:params) { { service: 'https://www.example.com/' } }
    it 'calls the process method of the ProxyTicketValidator' do
      processor = double('processor')
      CASino::ProxyTicketValidatorProcessor.should_receive(:new).and_return(processor)
      processor.should_receive(:process) do |params|
        params.should == controller.params
        controller.render nothing: true
      end
      get :proxy_validate, params
    end
  end

  describe 'GET "proxy"' do
    let(:params) { { service: 'https://www.example.com/' } }
    it 'calls the process method of the ProxyTicketProvider' do
      processor = double('processor')
      CASino::ProxyTicketProviderProcessor.should_receive(:new).and_return(processor)
      processor.should_receive(:process) do |params|
        params.should == controller.params
        controller.render nothing: true
      end
      get :create, params
    end
  end
end
