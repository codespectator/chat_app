class Message < ApplicationRecord
  validates :content, presence: true

  belongs_to :user

  def self.count_from_monday
    @count_from_monday ||= where(created_at: Time.now.beginning_of_week..).count
  end

  def self.count_since_last_message_for(user_id)
    @count_since_last_message_for ||= count_by_sql("
      SELECT COUNT(*) FROM messages
        WHERE created_at > (
          SELECT MAX(created_at)
          FROM messages
          WHERE user_id = #{user_id}
        );
    ")
  end
end
