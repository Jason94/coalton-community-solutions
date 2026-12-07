(asdf:defsystem "unique-fantasy-rpg"
  :defsystem-depends-on ("coalton-asdf")
  :depends-on ("coalton" "parsenip")
  :pathname "src/"
  :serial t
  :components
  (
   (:ct-file "types")
   (:ct-file "load")
   (:ct-file "main")
  )
  :in-order-to ((test-op (test-op "unique-fantasy-rpg/tests")))
)

(defsystem "unique-fantasy-rpg/tests"
  :author "Jason Walker"
  :license "MIT"
  :depends-on ("unique-fantasy-rpg"
               "coalton/testing"
               "fiasco")
  :components ((:module "tests"
                :serial t
                :components
                ((:ct-file "load")
                 (:ct-file "package")
                 )))
  :perform (test-op (op c)
            (uiop:with-current-directory ((asdf:system-source-directory c))
              (uiop:symbol-call '#:unique-fantasy-rpg/tests '#:run-tests))))
