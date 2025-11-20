class GenerateTimestampsService
  def self.call(podcast)
    client = ::Google::Cloud::Speech::V1::Speech::Client.new do |config|
      config.credentials = JSON.parse(ENV.fetch("TTS_CREDENTIALS"))
    end
    request = ::Google::Cloud::Speech::V1::CreateRecognizerRequest.new # (request fields as keyword arguments...)
    response = client.create_recognizer request

  end
end
