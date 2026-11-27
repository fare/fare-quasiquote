;;; -*- Lisp -*-

(defsystem "fare-quasiquote-test"
  :description "Tests for fare-quasiquote"
  :version (:read-file-line "version.text")
  :license "MIT"
  :author "Francois-Rene Rideau"
  :depends-on ("fare-quasiquote-extras" "hu.dwim.stefil")
  :components ((:file "quasiquote-test")
               (:file "test-core" :depends-on ("quasiquote-test"))
               (:file "test-printer" :depends-on ("quasiquote-test")))
  :perform (test-op (o c)
             (symbol-call :fare-quasiquote/test '#:run-tests)))
