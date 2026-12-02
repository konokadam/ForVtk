.PHONY: all Release clean cleanRelease
all: Release
Release:
	powershell -NoProfile -ExecutionPolicy Bypass -File ../build_vti.ps1
clean: cleanRelease
cleanRelease:
	powershell -NoProfile -ExecutionPolicy Bypass -File ../build_vti.ps1 -Clean
