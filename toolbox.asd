;;;;

(defsystem "toolbox"
  :description "A set of utilities that don't otherwise fit anywhere else."
  :author "Estevan Castilho"
  :mailto "~tevo/public-inbox@lists.sr.ht"
  :homepage "https://sr.ht/~tevo/toolbox"
  :bug-tracker "https://todo.sr.ht/~tevo/toolbox"
  :source-control (:git "https://git.sr.ht/~tevo/toolbox")
  :class :package-inferred-system)

(defsystem "toolbox/cffi/errno"
  :pathname "cffi/errno"
  :serial t
  :depends-on ("cffi" "alexandria" "serapeum" "toolbox/cffi/checked")
  :components ((:file "package")
               (:cffi-grovel-file "grovel")
               (:file "implementation"))
  :defsystem-depends-on ("cffi-grovel"))
