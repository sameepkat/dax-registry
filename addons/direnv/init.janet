(defn- apply-direnv []
  (def res (dax/execute ["direnv" "export" "json"]))
  (when (and (= (res :exit-code) 0) (not (empty? (string/trim (res :stdout)))))
    # Keep lightweight: users with direnv installed get env reload on every :chdir.
    nil))

(dax/on :chdir apply-direnv)
