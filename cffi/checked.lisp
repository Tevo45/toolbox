;;;;

(defpackage :toolbox/cffi/checked
  (:export #:checked)
  (:use :cl :alexandria)
  (:import-from :cffi #:defcfun #:define-foreign-type #:define-parse-method
                #:canonicalize-foreign-type #:translate-from-foreign))

(in-package :toolbox/cffi/checked)



(define-foreign-type checked ()
  ((predicate  :initarg :predicate)
   (on-failure :initarg :on-failure)))

(defun as-function (specifier)
  (if (functionp specifier)
      specifier
      (fdefinition specifier)))

(define-parse-method checked (&key test (test-not #'minusp) (base-type :int)
                                   (on-failure (required-argument :on-failure)))
  (assert (member (canonicalize-foreign-type base-type) '(:char :int :long :long-long)) nil
          "~a is not a signed integer type." base-type)
  (when (and (not test) test-not)
    (setf test (complement (as-function test-not))))
  (make-instance
   'checked
   :predicate (as-function test)
   :on-failure on-failure
   :actual-type base-type))

(defmethod translate-from-foreign (value (type checked))
  (with-slots (predicate on-failure) type
    (if (funcall predicate value)
        value
        (funcall on-failure value))))
