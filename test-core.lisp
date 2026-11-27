(in-package :fare-quasiquote/test)

(in-suite fare-quasiquote-test)
(deftest test-sized-vector ()
  (dolist (timing '(read macroexpand))
    (let ((*readtable* (copy-readtable nil)))
      (enable-quasiquote :table *readtable* :expansion-time timing)
      (signals error (eval (read-from-string "`#1()")))
      (is (equalp #() (eval (read-from-string "`#0()"))))
      (is (equalp #(:a :a :a) (eval (read-from-string "`#3(:a)"))))))
  (let ((length (1+ array-rank-limit)))
    (when (< length (min array-dimension-limit array-total-size-limit))
      (is (fare-quasiquote::valid-k-n-vector-p
           (cl:list 'n-vector length '(list value)))))))

(deftest test-single-list*-splice ()
  (let ((form (cl:list 'quasiquote
                       (cl:list (cl:list 'unquote-splicing
                                         '(list* (cl:list :one :two)))))))
    (is (equal '(:one :two) (eval form)))))

(deftest test-suppressed-reader ()
  (with-qq-syntax ()
    (let ((*features* (remove :fare-quasiquote-absent *features*)))
      (dolist (input '("#+fare-quasiquote-absent ,x :next"
                       "#+fare-quasiquote-absent ,@x :next"
                       "#+fare-quasiquote-absent ,.x :next"
                       "#+fare-quasiquote-absent #3() :next"))
        (is (eq :next (read-from-string input)))))))
