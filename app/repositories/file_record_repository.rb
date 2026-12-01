# Repository layer abstracting persistence concerns for FileRecord.
# It enables easy mocking/stubbing in tests and isolates ActiveRecord usage.
class FileRecordRepository
  # Returns all FileRecord instances ordered by newest first.
  def all
    FileRecord.order(created_at: :desc)
  end

  # Finds a FileRecord by its UUID/ID. Raises ActiveRecord::RecordNotFound on miss.
  #
  # @param id [Integer, String] the primary key
  # @return [FileRecord]
  def find(id)
    FileRecord.find(id)
  end

  # Persists a new FileRecord with an attached file.
  #
  # @param uploaded_io [ActionDispatch::Http::UploadedFile] the uploaded file object
  # @return [FileRecord] the persisted record
  # @raise [ActiveRecord::RecordInvalid] if validation fails
  def create(uploaded_io)
    record = FileRecord.new(
      filename: uploaded_io.original_filename,
      content_type: uploaded_io.content_type,
      byte_size: uploaded_io.size
    )
    record.file.attach(
      io: uploaded_io,
      filename: uploaded_io.original_filename,
      content_type: uploaded_io.content_type
    )
    record.save!
    record
  end
end