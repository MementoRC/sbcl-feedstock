#!/bin/bash

# Restore previous env vars if they were set.
unset SBCL_HOME
if [[ -n "$_SBCL_HOME_CONDA_BACKUP" ]]; then
    export SBCL_HOME=$_SBCL_HOME_CONDA_BACKUP
    unset _SBCL_HOME_CONDA_BACKUP
fi

unset CL_SOURCE_REGISTRY
if [[ "${_CL_SOURCE_REGISTRY_CONDA_BACKUP-__CONDA_UNSET__}" != "__CONDA_UNSET__" ]]; then
    export CL_SOURCE_REGISTRY=$_CL_SOURCE_REGISTRY_CONDA_BACKUP
fi
unset _CL_SOURCE_REGISTRY_CONDA_BACKUP
