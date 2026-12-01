# Seed data for development environment.

puts "Creating sample files..."

# Ensure ActiveStorage service directory exists
FileUtils.mkdir_p(Rails.root.join("storage"))

sample_files = [
  { filename: "sample.txt", content: "Hello, ActiveStorage!", content_type: "text/plain" },
  { filename: "image.png", content: Base64.decode64("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8Xw8AAn8B9V+TI5sAAAAASUVORK5CYII="), content_type: "image/png" }
]

sample_files.each do |sf|
  uploaded = ActionDispatch::Http::UploadedFile.new(
    filename: sf[:filename],
    type: sf[:content_type],
    tempfile: Tempfile.new(sf[:filename]).tap { |f| f.binmode; f.write(sf[:content]); f.rewind }
  )
  FileUploadService.new.call(uploaded)
  puts "Created #{sf[:filename]}"
end

puts "Seed completed."