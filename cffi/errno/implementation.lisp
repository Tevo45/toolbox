;;;;

(in-package :toolbox/cffi/errno)



(defcfun (c/strerror "strerror") :string
  (errnum :int))



(define-condition errno-error (error)
  ((errno   :initarg :errno :reader errno)
   (message :initarg :message))
  (:report (lambda (self stream)
             (with-slots (message) self
               (write message :stream stream)))))

(defun raise-errno-error (value &aux (errno *errno*))
  (declare (ignore value))
  (error 'errno-error :errno errno :message (c/strerror errno)))

(define-parse-method errno-checked (&optional (base-type :int))
  (parse-type `(checked :test-not minusp
                        :base-type ,base-type
                        :on-failure raise-errno-error)))

(deftype errno () `(signed-byte ,(foreign-type-size :int)))
