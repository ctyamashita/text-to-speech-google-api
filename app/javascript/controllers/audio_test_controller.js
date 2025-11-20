import { Controller } from "@hotwired/stimulus"
import { MediaRecorder } from 'extendable-media-recorder';

// Connects to data-controller="audio-test"
export default class extends Controller {
  connect() {
    console.log('audio test connected')
    if (navigator.mediaDevices && navigator.mediaDevices.getUserMedia) {
      console.log("getUserMedia supported.");
      navigator.mediaDevices.getUserMedia(
        // constraints - only audio needed for this app
        {
          audio: true,
        },
      ).then((stream) => {
          const mediaRecorder = new MediaRecorder(stream, {mimeType: 'audio/wav'});
          let loopSection

          record.addEventListener('click', () => {
            isRecording = true
            mediaRecorder.start();
            loopSection = setInterval(() => {
              mediaRecorder.stop();
              mediaRecorder.start();
            }, 1200 * 1000);
            console.log(mediaRecorder.state);
            console.log("recorder started");
            record.style.background = "red";
            record.style.color = "black";
            record.setAttribute('disabled', '')
          })

          stop.addEventListener('click', () => {
            isRecording = false
            mediaRecorder.stop();
            clearInterval(loopSection)
            console.log(mediaRecorder.state);
            console.log("recorder stopped");
            record.style.background = "";
            record.style.color = "";
            record.removeAttribute('disabled')
          })

          let chunks = [];

          mediaRecorder.ondataavailable = (e) => {
            chunks.push(e.data);
          };

          mediaRecorder.onstop = (e) => {
            const mimeType = mediaRecorder.mimeType;
            // console.log("recorder stopped");
            console.log({ soundDetected });

            // const clipName = prompt("Enter a name for your sound clip");

            const clipContainer = document.createElement("article");
            const clipLabel = document.createElement("p");
            const audio = document.createElement("audio");
            const deleteButton = document.createElement("button");

            clipContainer.classList.add("clip");
            audio.setAttribute("controls", "");
            deleteButton.textContent = "Delete";
            counter++
            clipLabel.textContent = `record ${counter}`;

            clipContainer.appendChild(audio);
            clipContainer.appendChild(clipLabel);
            clipContainer.appendChild(deleteButton);
            soundClips.appendChild(clipContainer);

            const blob = new Blob(chunks, { type: mimeType });
            chunks = [];
            const audioURL = window.URL.createObjectURL(blob);
            audio.src = audioURL;

            deleteButton.onclick = (e) => {
              let evtTgt = e.target;
              evtTgt.parentNode.parentNode.removeChild(evtTgt.parentNode);
            };
          };

          // detectSoundHandler(stream)
        })

        // Error callback
        .catch((err) => {
          console.error(`The following getUserMedia error occurred: ${err}`);
        });
    } else {
      console.log("getUserMedia not supported on your browser!");
    }
  }
}
