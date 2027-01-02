@if defined SBCL_HOME (
     @set "_SBCL_HOME_BACKUP=%SBCL_HOME%"
)
@set "SBCL_HOME=%CONDA_PREFIX%\lib\sbcl"

@rem Prepend the conda source tree; unset/empty adds a trailing empty entry, s-expression values are left unchanged.
@set "_CL_SOURCE_REGISTRY_BACKUP=%CL_SOURCE_REGISTRY%"
@if not defined CL_SOURCE_REGISTRY goto :cl_sr_empty
@if "%CL_SOURCE_REGISTRY:~0,1%"=="(" goto :cl_sr_done
@set "CL_SOURCE_REGISTRY=%CONDA_PREFIX%\share\common-lisp\source//;%CL_SOURCE_REGISTRY%"
@goto :cl_sr_done
:cl_sr_empty
@set "CL_SOURCE_REGISTRY=%CONDA_PREFIX%\share\common-lisp\source//;"
:cl_sr_done
