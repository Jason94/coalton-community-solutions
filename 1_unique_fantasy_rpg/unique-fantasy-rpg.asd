(asdf:defsystem "unique-fantasy-rpg"
  :defsystem-depends-on ("coalton-asdf")
  :depends-on ("coalton" "parsenip")
  :pathname "src/"
  :serial t
  :components
  (
    (:ct-file "main")
  )
)
