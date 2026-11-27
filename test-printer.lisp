(in-package :fare-quasiquote/test)

(in-suite fare-quasiquote-test)

(deftest pprint-vector-length ()
  (let ((form (rq "`#16(,b)")))
    (dolist (base '(2 10 16))
      (dolist (radix '(nil t))
        (let ((printed (with-qq-syntax ()
                         (write-to-string form :base base :radix radix))))
          (is (equalp (eval form) (eval (rq printed)))))))))

(deftest pprint-literal-escapes ()
  (dolist (source '("`(,b . ,nil)" "`(,b . ,7)" "`(,@nil ,b)" "`(,.nil ,b)"))
    (let ((form (rq source)))
      (is (equal (eval form) (eval (rq (pq form)))))))
  (is (equal "42" (pq '(unquote 42)))))

(deftest named-readtable-expansion-time ()
  (let* ((source "`(,b)")
         (expected (rq source)))
    (with-qq-syntax ()
      (let ((*readtable* (named-readtables:find-readtable :fare-quasiquote)))
        (is (equal expected (read-from-string source)))))))
