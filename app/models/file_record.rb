# == Schema Information
#
# Table name: file_records
#
#  id          :bigint           not null, primary key
#  filename    :string           not null
#  content_type: string
#  byte_size   :bigint
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#
class FileRecord < ApplicationRecord
  has_one_attached :file

  validates :filename, presence: true
  validate :file_presence_and_type

  private

  # Ensure an attached file exists and its content type is allowed.
  def file_presence_and_type
    unless file.attached?
      errors.add(:file, "must be attached")
      return
    end

    allowed = %w[image/png image/jpg image/jpeg application/pdf text/plain]
    unless allowed.include?(file.content_type)
      errors.add(:file, "type #{file.content_type} is not permitted")
    end
  end
end