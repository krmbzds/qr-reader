require "sinatra"
require "sinatra/json"
require "mini_magick"
require "securerandom"
require "shellwords"

set :bind, "0.0.0.0"
set :port, 9292

AUTH_TOKEN = ENV["AUTH_TOKEN"] or abort("ERROR: AUTH_TOKEN environment variable not set")

before do
  pass if request.path_info == "/health"

  bearer = request.env["HTTP_AUTHORIZATION"].to_s[/Bearer (.+)/, 1]
  halt 401, json(error: "Missing or invalid Authorization header") unless bearer
  halt 403, json(error: "Invalid token") unless bearer == AUTH_TOKEN
end

get "/health" do
  json status: "ok"
end

post "/scan" do
  file = params.dig(:file, :tempfile)
  halt 400, json(error: "Missing file parameter") unless file

  filename = params[:file][:filename]
  ext = File.extname(filename).downcase
  temp_input = write_tempfile(file, ext)

  image_paths = (ext == ".pdf") ? convert_pdf_to_images(temp_input) : [temp_input]
  qr_data = image_paths.lazy.map { scan_qr(it) }.detect(&:itself)

  cleanup_files([temp_input, *image_paths])

  qr_data ? json(qr_code: qr_data) : halt(404, json(error: "No QR code found"))
end

helpers do
  def scan_qr(path)
    output = `zbarimg --quiet --raw #{Shellwords.escape(path)} 2>/dev/null`
    str = output.strip
    str unless str.empty?
  end

  def convert_pdf_to_images(path)
    output_pattern = "/tmp/#{SecureRandom.uuid}-%03d.png"

    images = []
    begin
      image = MiniMagick::Image.read(File.open(path))
      image.pages.each_with_index do |page, index|
        page.write(output_pattern.sub("%03d", format("%03d", index)))
        images << output_pattern.sub("%03d", format("%03d", index))
      end
    rescue => e
      halt 500, json(error: "Failed to convert PDF: #{e.message}")
    end

    images
  end

  def write_tempfile(file, ext)
    path = "/tmp/#{SecureRandom.uuid}#{ext}"
    File.write(path, file.read)
    path
  end

  def cleanup_files(paths)
    paths.compact.each { |p| File.delete(p) if File.exist?(p) }
  end
end
