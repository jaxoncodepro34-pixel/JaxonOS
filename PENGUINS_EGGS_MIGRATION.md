# JaxonOS — migration to Penguins' Eggs

## Decision

JaxonOS will use Debian 13 (Trixie) as its base and Penguins' Eggs as the live-ISO remastering engine. The existing `main` branch and earlier experimental build branches are preserved.

This migration is developed on `migration/penguins-eggs` so it can be reviewed before anything is merged into `main`.

## Important build rule

Do **not** remaster the developer's everyday MX Linux installation as the JaxonOS release image. Eggs remasters the currently running Linux system; therefore the source system must first be a clean, dedicated Debian 13 environment configured as JaxonOS. A dedicated installation on a spare drive is preferred. A virtual machine may be considered only if the host has enough memory and disk space.

## Intended build flow

1. Prepare a clean Debian 13 amd64 base.
2. Install and configure the chosen desktop, branding, packages, and JaxonOS defaults.
3. Install the current `penguins-eggs` package and optional `penguins-gui`.
4. Configure and verify the live user and installer.
5. Produce a standard live ISO with Eggs.
6. Test the ISO in a virtual machine or from USB before publishing it.
7. Publish the ISO with checksums and a build manifest only after tests pass.

## Upstream references

- Penguins' Eggs: https://github.com/pieroproietti/penguins-eggs
- Quick start and supported distributions: https://github.com/pieroproietti/penguins-eggs/blob/main/DOCS/2-user-manual/1-quickstart.md
- Package downloads: https://sourceforge.net/projects/penguins-eggs/files/

## Known constraints

The developer's computer is an older Intel i3-6006U system with Intel HD 520 graphics and about 3.7 GiB RAM. Avoid memory-heavy parallel builds and avoid assuming that a full desktop VM will run comfortably. The host OS is MX Linux / Debian 13; it is not the release source system.

## Current status

- Repository identified: `jaxoncodepro34-pixel/JaxonOS`.
- Existing `main` and experimental fix branches preserved.
- Migration branch created.
- No ISO has been built or tested yet.
- Do not claim a release-ready ISO until boot and installation tests succeed.
