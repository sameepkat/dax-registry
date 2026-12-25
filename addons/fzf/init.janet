# Fuzzy find and print selected file path
(dax/register-command "ff"
  (fn [& args]
    (def res (dax/execute @["fzf" ;args]))
    (when (= (res :exit-code) 0)
      (print (string/trim (res :stdout))))
    (res :exit-code)))

# Fuzzy cd into a subdirectory
(dax/register-command "fc"
  (fn [& args]
    (def find_res (dax/execute ["find" "." "-maxdepth" "4" "-type" "d" "-not" "-path" "*/.*"]))
    (when (not= (find_res :exit-code) 0) (break (find_res :exit-code)))
    (def res (dax/execute ["fzf"]))
    (if (= (res :exit-code) 0)
      (do
        (def target (string/trim (res :stdout)))
        (if (not (empty? target))
          (do (dax/cd target) 0)
          1))
      (res :exit-code))))
