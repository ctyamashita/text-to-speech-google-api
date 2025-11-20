class AttachAudioService
  def self.call(podcast)
    client = Google::Cloud::TextToSpeech.text_to_speech do |config|
      config.credentials = JSON.parse(ENV.fetch("TTS_CREDENTIALS"))
    end

    mode = podcast.transcript.strip.start_with?("<speak>") ? "ssml" : "text"
    # more details on > https://cloud.google.com/text-to-speech/docs/ssml
    # if transcript is ssml should look like this:
    # <speak>
    #   Japanese Daycares
    #   <voice language="ja-JP">
    #     日本の保育園
    #   </voice>
    # </speak>

    tts_response = client.synthesize_speech(
      input: { mode => podcast.transcript },
      voice: { language_code: "en-US", name: "en-US-Journey-D" },
      audio_config: { audio_encoding: "MP3" }
    )

    audio_string = tts_response.audio_content # base64 string format

    audio_path = Rails.root.join("app", "assets", "audio", "output-#{podcast.id}.mp3")
    File.new(audio_path, "w") # creating audio_file

    # writing on audio_file
    File.open audio_path,
      "wb" do |file|
        file.write audio_string, "mp3"
      end

    audio_file = File.open(audio_path, "r")

    # blob = ActiveStorage::Blob.create_and_upload!(
    # io: audio_file,
    # filename: "audio_file.mp3",
    # content_type: "audio"
    # )


    blob = podcast.audio.attach(io: audio_file, filename: "audio.mp3", content_type: "auto")
    blob.analyze
    duration = blob.metadata["duration"]
    podcast.duration = duration
    
    # deleting audio_file
    File.delete(audio_path)

    podcast.save
    # GenerateTimestampsService.call(podcast)
  end
end
