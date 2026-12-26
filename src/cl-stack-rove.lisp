(defpackage #:cl-stack-rove
  (:use #:cl)
  (:export #:set-environment-variable))
(in-package #:cl-stack-rove)

(defun set-environment-variable (name value)
  "Set the environment variable NAME to the string VALUE, or unset it when VALUE
is NIL, through process-protocol. Signals its PROCESS-ERROR when that fails."
  (setf (process-protocol:environment-variable name) value))

(setf rove:*environment-setter* #'set-environment-variable)
