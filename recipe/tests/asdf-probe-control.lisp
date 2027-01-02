(require :asdf)
(assert (null (asdf:find-system :asdf-probe nil)) () "asdf-probe found without CL_SOURCE_REGISTRY")
(format t "asdf probe control ok~%")
