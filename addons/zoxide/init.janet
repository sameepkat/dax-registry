(dax/on :chdir
  (fn []
    (dax/execute ["zoxide" "add" (dax/cwd)])))

(dax/register-command "z"
  (fn [& args]
    (def cmd (if (empty? args) ["zoxide" "query"] @["zoxide" "query" ;args]))
    (def res (dax/execute cmd))
    (if (= (res :exit-code) 0)
      (do
        (def target (string/trim (res :stdout)))
        (if (not (empty? target))
          (do (dax/cd target) 0)
          1))
      (do
        (eprint (string/trim (res :stderr)))
        (res :exit-code)))))

(dax/register-command "zi"
  (fn [& args]
    (def res (dax/execute @["zoxide" "query" "-i" ;args]))
    (if (= (res :exit-code) 0)
      (do
        (def target (string/trim (res :stdout)))
        (if (not (empty? target))
          (do (dax/cd target) 0)
          1))
      (res :exit-code))))
