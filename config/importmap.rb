# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"
pin "extendable-media-recorder" # @9.2.31
pin "@babel/runtime/helpers/classCallCheck", to: "@babel--runtime--helpers--classCallCheck.js" # @7.28.4
pin "@babel/runtime/helpers/createClass", to: "@babel--runtime--helpers--createClass.js" # @7.28.4
pin "@babel/runtime/helpers/slicedToArray", to: "@babel--runtime--helpers--slicedToArray.js" # @7.28.4
pin "automation-events" # @7.1.13
pin "broker-factory" # @3.1.10
pin "fast-unique-numbers" # @9.0.24
pin "media-encoder-host" # @9.0.23
pin "media-encoder-host-broker" # @8.0.22
pin "multi-buffer-data-view" # @6.0.24
pin "recorder-audio-worklet" # @6.0.51
pin "rxjs-interop" # @2.0.0
pin "standardized-audio-context" # @25.3.77
pin "subscribable-things" # @2.1.55
pin "worker-factory" # @7.0.46
