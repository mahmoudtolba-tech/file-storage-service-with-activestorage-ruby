# Service object handling the upload use‑case.
# It delegates persistence to the repository and encapsulates any additional
# business rules (e.g., antivirus scanning, quota checks) in the future.
class FileUploadService
  def initialize(repository: FileRecordRepository.new)
    @repository = repository
  end

  # Executes the upload.
  #
  # @param uploaded_io [ActionDispatch::Http::UploadedFile]
  # @return [FileRecord] the newly created record
  # @raise [StandardError] for any unexpected failures
  def call(uploaded_io)
    ActiveRecord::Base.transaction do
      @repository.create(uploaded_io)
    end
  rescue ActiveRecord::RecordInvalid => e
    Rails.logger.warn "File upload failed validation: #{e.record.errors.full_messages.join(', ')}"
    raise
  rescue => e
    Rails.logger.error "Unexpected error during file upload: #{e.message}"
    raise
  end
end