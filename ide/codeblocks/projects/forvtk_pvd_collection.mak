.PHONY: all Release clean cleanRelease
all: Release
Release:
	powershell -NoProfile -ExecutionPolicy Bypass -File ../build_libraries.ps1 -Target pvd
clean: cleanRelease
cleanRelease:
	powershell -NoProfile -ExecutionPolicy Bypass -File ../build_libraries.ps1 -Target pvd -Clean
