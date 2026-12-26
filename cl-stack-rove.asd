(defsystem "cl-stack-rove"
  :version "0.1.0"
  :description "Fills in Rove's hooks with cl-stack systems: environment variables on every Lisp"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ((:version "rove" "0.16.0")
               (:version "process-protocol" "0.18.0"))
  :pathname "src"
  :components ((:file "cl-stack-rove"))
  :in-order-to ((test-op (test-op "cl-stack-rove/tests"))))

(defsystem "cl-stack-rove/tests"
  :depends-on ("cl-stack-rove"
               (:version "process-protocol" "0.18.0")
               (:version "rove" "0.16.0")
               ;; for Rove's own tests
               "bordeaux-threads" "cl-ppcre"
               ;; Rove's own tests that change the environment
               "rove/tests/cli-help"
               "rove/tests/github-annotations"
               "rove/tests/agent-default-reporter"
               "rove/tests/fork")
  :pathname "tests"
  :components ((:file "environment-test"))
  :perform (test-op (o c)
                    (let ((failed (remove-if (lambda (suite) (symbol-call :rove :run suite))
                                             (list c
                                                   :rove/tests/cli-help
                                                   :rove/tests/github-annotations
                                                   :rove/tests/agent-default-reporter
                                                   :rove/tests/fork))))
                      (when failed
                        (error "tests failed: ~{~A~^, ~}" failed)))))
