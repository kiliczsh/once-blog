class Post < ApplicationRecord
  validates :title, presence: true
  validates :body, presence: true

  scope :published, -> { where.not(published_at: nil).where(published_at: ..Time.current).order(published_at: :desc) }
  scope :drafts, -> { where(published_at: nil).order(updated_at: :desc) }

  def published?
    published_at.present? && published_at <= Time.current
  end

  def to_param
    "#{id}-#{title.parameterize}"
  end

  def reading_time
    words = body.split.size
    minutes = (words / 200.0).ceil
    "#{minutes} min read"
  end
end
