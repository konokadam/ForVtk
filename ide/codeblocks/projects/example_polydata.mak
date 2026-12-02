.PHONY: all Release clean cleanRelease
all: Release
Release:
	powershell -NoProfile -ExecutionPolicy Bypass -File ../build_vtp.ps1
clean: cleanRelease
cleanRelease:
	powershell -NoProfile -ExecutionPolicy Bypass -File ../build_vtp.ps1 -Clean
