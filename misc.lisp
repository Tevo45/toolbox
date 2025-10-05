;;;;

(defpackage :toolbox/misc
  (:export #:with-deferred-execution #:defer #:cancel
           #:clone-hash-table #:transform-hash-into #:transform-hash #:individually)
  (:use :cl :alexandria :serapeum))

(in-package :toolbox/misc)



(defparameter *deferred-blocks* '#:deferred-blocks)

(defmacro with-deferred-execution (&body body)
  `(let ((,*deferred-blocks* nil))
     (declare (ignorable ,*deferred-blocks*))
     (unwind-protect (progn ,@body)
       (loop for (key block) on ,*deferred-blocks* by #'cddr do
         (funcall block)))))

(defmacro defer (label &body body)
  `(setf (getf ,*deferred-blocks* ,(the symbol label)) (lambda () ,@body)))

(defmacro cancel (label)
  `(remf ,*deferred-blocks* ,(the symbol label)))



(defun clone-hash-table (hash)
  (make-hash-table
   :test (hash-table-test hash)
   :size (hash-table-size hash)))

(defun transform-hash-into (target function hash)
  (do-hash-table (key value hash)
    (multiple-value-bind (new-key new-value) (funcall function key value)
      (setf (gethash new-key target) new-value))))

;; ...
(defun transform-hash (function hash)
  (lret ((transformed (clone-hash-table hash)))
    (transform-hash-into transformed function hash)))

(defun individually (key-f value-f)
  (lambda (key value)
    (values (funcall key-f key) (funcall value-f value))))
