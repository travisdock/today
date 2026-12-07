class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :api_tokens, dependent: :destroy
  has_many :todos, dependent: :destroy
  has_many :projects, dependent: :destroy
  has_many :events, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  # Voice commands are disabled app-wide for now, regardless of the per-user columns.
  def voice_agent_enabled? = false
  def streaming_voice_enabled? = false
end
