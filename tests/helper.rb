# frozen_string_literal: true

def deploy(message, **extra)
  { cursor: 'abc', deploy: { id: 'dep-1', status: 'deactivated', trigger: 'new_commit',
                             createdAt: '2026-12-25T17:47:00Z',
                             startedAt: '2026-12-25T17:47:00Z', finishedAt: '2026-12-25T17:48:29Z', commit: { id: '1582a35', message: } }.merge(extra) }
end

DEPLOYS = [
  deploy("Merge pull request #399 from Org/branch-a\n\nKeep crawlers off filtered gym list pages", status: 'live'),
  deploy('Merge pull request #347 from Org/branch-b', trigger: 'deployed_by_render', finishedAt: '2026-12-25T17:47:26Z'),
  deploy("Fix <b>login</b> & signup (#12)\n\nLonger explanation", status: 'build_failed'),
  deploy("Merge pull request #336 from Org/c\r\n\r\nRedpoint HQ and Squarespace event sources with a very long title that keeps going", status: 'build_in_progress', finishedAt: nil),
  *Array.new(16) { |i| deploy("Commit number #{i}") }
].freeze

RENDER_URL = 'https://api.render.com/v1/services/srv-test/deploys?limit=100'
FIELDS = { render_api_key: 'rnd_test', service_id: 'srv-test' }.freeze
