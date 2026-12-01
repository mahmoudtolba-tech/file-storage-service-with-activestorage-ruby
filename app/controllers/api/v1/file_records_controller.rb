module Api
  module V1
    class FileRecordsController < ApplicationController
      # Protect from forgery for API (or use null session)
      protect_from_forgery with: :null_session

      before_action :set_file_record, only: [:show, :download]

      # GET /api/v1/file_records
      def index
        repository = FileRecordRepository.new
        records = repository.all

        render json: records.map { |r| serialize(r) }, status: :ok
      end

      # GET /api/v1/file_records/:id
      def show
        render json: serialize(@file_record), status: :ok
      end

      # POST /api/v1/file_records
      def create
        uploaded_io = params[:file]
        unless uploaded_io.present?
          render json: { error: "Missing file parameter" }, status: :bad_request and return
        end

        service = FileUploadService.new
        record = service.call(uploaded_io)

        render json: serialize(record), status: :created
      rescue ActiveRecord::RecordInvalid => e
        render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
      rescue => e
        Rails.logger.error "File upload unexpected error: #{e.message}"
        render json: { error: "Internal server error" }, status: :internal_server_error
      end

      # GET /api/v1/file_records/:id/download
      def download
        service = FileDownloadService.new
        signed_url = service.call(@file_record.id)

        redirect_to signed_url, allow_other_host: true
      rescue ActiveRecord::RecordNotFound
        render json: { error: "File not found" }, status: :not_found
      rescue => e
        Rails.logger.error "Download error: #{e.message}"
        render json: { error: "Unable to generate download URL" }, status: :internal_server_error
      end

      private

      def set_file_record
        @file_record = FileRecordRepository.new.find(params[:id])
      end

      def serialize(record)
        {
          id: record.id,
          filename: record.filename,
          content_type: record.content_type,
          byte_size: record.byte_size,
          created_at: record.created_at.iso8601
        }
      end
    end
  end
end