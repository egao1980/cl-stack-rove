(defpackage #:cl-stack-rove/tests
  (:use #:cl #:rove))
(in-package #:cl-stack-rove/tests)

(defparameter *name* "CL_STACK_ROVE_TEST")

(deftest loading-sets-the-hook
  (ok (eq *environment-setter* #'cl-stack-rove:set-environment-variable)))

(deftest with-local-envs-sets-and-unsets
  (cl-stack-rove:set-environment-variable *name* nil)
  (with-local-envs (list (cons *name* "inside"))
    (ok (equal "inside" (uiop:getenv *name*)) "UIOP sees it")
    (ok (equal "inside" (process-protocol:environment-variable *name*))))
  (ok (null (uiop:getenv *name*)) "absent again"))

(deftest with-local-envs-restores-a-value
  (unwind-protect
       (progn
         (cl-stack-rove:set-environment-variable *name* "before")
         (catch 'out
           (with-local-envs (list (cons *name* "inside"))
             (throw 'out nil)))
         (ok (equal "before" (uiop:getenv *name*))))
    (cl-stack-rove:set-environment-variable *name* nil)))

(deftest a-child-process-sees-the-variable
  (with-local-envs (list (cons *name* "inside"))
    (ok (search (format nil "~A=inside" *name*)
                (uiop:run-program #+(or windows win32 mswindows) "set"
                                  #-(or windows win32 mswindows) "env"
                                  :output :string)))))
