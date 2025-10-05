;;;;

(in-package :toolbox/cffi/errno)



(include "errno.h")

(cvar ("errno" *errno*) :int)
