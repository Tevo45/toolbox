;;;;

(defpackage :toolbox/cffi/errno
  (:export #:errno #:*errno* #:errno-checked)
  (:use :cl :alexandria :serapeum)
  (:import-from :cffi #:define-parse-method #:parse-type #:defcfun #:foreign-type-size)
  (:import-from :toolbox/cffi/checked #:checked))
