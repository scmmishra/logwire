# == Schema Information
#
# Table name: log_entries
#
#  id         :bigint           not null, primary key
#  action     :string
#  controller :string
#  data       :jsonb            not null
#  level      :string
#  logged_at  :datetime
#  message    :text
#  method     :string
#  path       :string
#  status     :integer
#  tags       :jsonb
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  request_id :string
#  source_id  :bigint
#
# Indexes
#
#  index_log_entries_on_data                               (data) USING gin
#  index_log_entries_on_source_id                          (source_id)
#  index_log_entries_on_source_id_and_level_and_logged_at  (source_id,level,logged_at)
#  index_log_entries_on_source_id_and_logged_at            (source_id,logged_at)
#  index_log_entries_on_source_id_and_request_id           (source_id,request_id)
#  index_log_entries_on_tags                               (tags) USING gin
#
# Foreign Keys
#
#  fk_rails_...  (source_id => sources.id)
#
require "test_helper"

class LogEntryTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
