(require :asdf)
(asdf:load-system :asdf-probe)
(assert (= 42 (uiop:symbol-call :asdf-probe :answer)))
;; the system must come from the environment's share/common-lisp/source tree
(let ((prefix (uiop:getenv "PREFIX")))
  (assert (and prefix (plusp (length prefix))) () "PREFIX is not set")
  (let* ((expected (truename (uiop:ensure-directory-pathname
                              (concatenate 'string prefix "/share/common-lisp/source/asdf-probe"))))
         (actual (truename (asdf:system-source-directory :asdf-probe))))
    (assert (equal (namestring expected) (namestring actual)) ()
            "asdf-probe found at ~a, expected ~a" actual expected)
    (format t "asdf probe ok: ~a~%" actual)))
