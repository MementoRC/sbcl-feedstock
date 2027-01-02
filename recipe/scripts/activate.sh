export _SBCL_HOME_CONDA_BACKUP=${SBCL_HOME:-}
export SBCL_HOME=$CONDA_PREFIX/lib/sbcl

# Prepend the conda source tree; unset/empty adds a trailing empty entry (inherit ASDF defaults), s-expression values are left unchanged.
export _CL_SOURCE_REGISTRY_CONDA_BACKUP=${CL_SOURCE_REGISTRY-__CONDA_UNSET__}
case ${CL_SOURCE_REGISTRY-} in
    "") CL_SOURCE_REGISTRY="$CONDA_PREFIX/share/common-lisp/source//:" ;;
    "("*) ;;
    *) CL_SOURCE_REGISTRY="$CONDA_PREFIX/share/common-lisp/source//:$CL_SOURCE_REGISTRY" ;;
esac
export CL_SOURCE_REGISTRY
