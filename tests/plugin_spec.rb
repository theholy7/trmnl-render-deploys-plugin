# frozen_string_literal: true

require_relative 'helper'

RSpec.describe 'Render Deploys' do
  let(:mocks) { { RENDER_URL => { json: DEPLOYS } } }
  let(:custom_fields) { FIELDS }

  it_behaves_like 'a publishable recipe'
end
