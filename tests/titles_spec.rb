# frozen_string_literal: true

require_relative 'helper'

RSpec.describe 'Deploy list' do
  def screen(answer, **options)
    trmnl.render(custom_fields: FIELDS, mocks: { RENDER_URL => answer }, **options)
  end

  it 'trims titles and labels deploys' do
    page = screen({ json: DEPLOYS })
    expect(page).to have_text('Keep crawlers off filtered gym list pages')
    expect(page).to have_text('PR #347')
    expect(page).to have_text('Fix <b>login</b> & signup (#12)')
    expect(page).to have_text('Redpoint HQ and Squarespace')
    expect(page).to have_no_text('Merge pull request')
    expect(page).to have_no_text('Longer explanation')
    expect(page).to have_no_text('Trigger')
    expect(page).to have_text('Failed')
    expect(page).to have_text('Dec 25, 17:47')
  end

  it 'shows times in the user\'s time zone' do
    page = screen({ json: DEPLOYS }, variables: { trmnl: { user: { utc_offset: 3600 } } })
    expect(page).to have_text('Dec 25, 18:47')
  end

  it 'shows how long each deploy took, or a dash while it runs' do
    page = screen({ json: DEPLOYS })
    cells = page.all('tbody tr td:last-child').first(4).map { |cell| cell.text.strip }
    expect(cells).to eq(['1m 29s', '26s', '1m 29s', '-'])
  end

  it 'counts only my successful deploys from the last 7 days' do
    old = { startedAt: '2026-12-20T11:58:00Z', finishedAt: '2026-12-20T11:59:00Z' }
    just_inside = { startedAt: '2026-12-20T12:00:00Z', finishedAt: '2026-12-20T12:01:00Z' }
    list = [deploy('A', status: 'live'), deploy('B'), deploy('C', **just_inside), deploy('D', **old),
            deploy('E', trigger: 'deployed_by_render'), deploy('F', status: 'build_failed'),
            deploy('G', status: 'build_in_progress', finishedAt: nil)]
    page = screen({ json: list }, now: '2026-12-27T12:00:00Z')
    expect(page).to have_text('3 shipped in 7 days')
    expect(page).to have_text('Shipped')
    expect(page).to have_no_text('Deployed')
  end

  it 'sends the API key the way Render documents it' do
    sent = nil
    screen(->(request) { sent = request[:headers]; { json: DEPLOYS } })
    expect(sent.to_h.transform_keys { |name| name.to_s.downcase }['authorization']).to eq('Bearer rnd_test')
  end

  it 'shows Render\'s error message' do
    expect(screen({ status: 401, json: { message: 'Unauthorized' } })).to have_text('Unauthorized')
  end

  it 'says when there are no deploys' do
    expect(screen({ json: [] })).to have_text('No deploys yet')
  end
end
