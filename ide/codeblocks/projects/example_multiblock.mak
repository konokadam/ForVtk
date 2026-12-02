.PHONY: all Release clean cleanRelease
all: Release
Release:
	powershell -NoProfile -ExecutionPolicy Bypass -File ../build_vtm.ps1
clean: cleanRelease
cleanRelease:
	powershell -NoProfile -ExecutionPolicy Bypass -File ../build_vtm.ps1 -Clean
