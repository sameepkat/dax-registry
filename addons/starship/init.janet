(var- last-status 0)
(var- last-duration 0)

(defn- update-starship-prompt []
  (def res (dax/execute ["starship" "prompt"
                         (string "--status=" last-status)
                         (string "--cmd-duration=" last-duration)
                         (string "--path=" (dax/cwd))]))
  (when (= (res :exit-code) 0)
    (dax/set-prompt (res :stdout)))
  (def rres (dax/execute ["starship" "prompt" "--right"
                          (string "--status=" last-status)
                          (string "--cmd-duration=" last-duration)
                          (string "--path=" (dax/cwd))]))
  (when (and (= (rres :exit-code) 0)
             (not (empty? (string/trim (rres :stdout)))))
    (dax/set-rprompt-format (string/trim (rres :stdout)))))

(dax/setenv "STARSHIP_SHELL" "dax")

(dax/on :startup update-starship-prompt)
(dax/on :chdir update-starship-prompt)
(dax/on :postexec
  (fn [cmd status duration-ms]
    (set last-status status)
    (set last-duration (math/round duration-ms))
    (update-starship-prompt)))
