# Documentation

## Dependencies

* python3
* mkdocs

We assume that python is present (python >= 3.9)

    pip install mkdocs --user

## Usage

To generate all documentation, at the root of the project, do:


    scripts/generate-docs 
    mkdocs build

The documentation will be in `./site`

## Portable Linux build

To reproduce `buildlinuxportable` locally, create its portable archive, and
test the user installer from that archive:

    scripts/buildlinuxportable-local.sh

The script installs the job's Ubuntu build dependencies using `apt` and writes
all build output to `local-build/linux-portable/`. It requires PipeWire
development headers >= 0.3.50 (`libpipewire-0.3-dev`), so the host must be at
least Ubuntu 24.04.

## Updating submodules

CI builds against the Csound commit pinned by the `csound` git submodule.
To update the pins, run:

    scripts/update-submodules release      # latest stable Csound release
    scripts/update-submodules prerelease   # latest release, including prereleases
    scripts/update-submodules tag 7.1.0-beta.0  # specific tag
    scripts/update-submodules develop      # latest Csound develop

Add `--commit` to commit the updated submodule pins automatically.
