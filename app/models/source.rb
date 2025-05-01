# == Schema Information
#
# Table name: sources
#
#  id         :bigint           not null, primary key
#  name       :string
#  token      :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_sources_on_name   (name) UNIQUE
#  index_sources_on_token  (token) UNIQUE
#
class Source < ApplicationRecord
end
