# Service that generates a signed, time‑limited URL for downloading a stored file.
# The URL is valid for 5 minutes by default.
class FileDownloadService
  DEFAULT_EXPIRY = 5.minutes

  def initialize(repository: FileRecordRepository.new, expiry: DEFAULT_EXPIRY)
    @repository = repository
    @expiry = expiry
  end

  # Returns a URL string that redirects to the actual blob.
  #
  # @param id [Integer, String] the FileRecord identifier
  # @return [String] signed URL
  # @raise [ActiveRecord::RecordNotFound] if the record does not exist
  # @raise [StandardError] if the file is missing
  def call(id)
    record = @repository.find(id)
    raise StandardError, "File not attached" unless record.file.attached?

    Rails.application.routes.url_helpers.rails_blob_url(
      record.file,
      disposition: "attachment",
      only_path: false,
      expires_in: @expiry
    )
  end
end