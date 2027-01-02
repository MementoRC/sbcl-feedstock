@if defined _SBCL_HOME_BACKUP (
    @set "SBCL_HOME=%_SBCL_HOME_BACKUP%"
    @set "_SBCL_HOME_BACKUP="
) else (
    @set "SBCL_HOME="
)

@if defined _CL_SOURCE_REGISTRY_BACKUP (
    @set "CL_SOURCE_REGISTRY=%_CL_SOURCE_REGISTRY_BACKUP%"
    @set "_CL_SOURCE_REGISTRY_BACKUP="
) else (
    @set "CL_SOURCE_REGISTRY="
)
