
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:mode :native) (:reload-fn 'app.main/main!) (:target :native)
      :modules $ []
  :files $ {}
    'app.lib $ %{} 'FileEntry
      :defs $ {} $ 'call-lib
        %{} 'CodeEntry
          :code $ quote $ defn call-lib () (println "|Calling lib") &unit
          :schema $ quote $ Fn (-> Unit) (:features :io)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.lib
    'app.main $ %{} 'FileEntry
      :defs $ {} $ 'main!
        %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Calling main function:" $ + 1 2 3 4 10
            println $ range 100
            call-lib
          :schema $ quote $ Fn (-> Unit) (:features :io)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          app.lib :refer $ call-lib
