#!/bin/bash

if [ ! -f "${HOME}/.config/hsd-chezmoi/key.txt" ]; then
    mkdir -p "${HOME}/.config/hsd-chezmoi"
    chezmoi age decrypt --output "${HOME}/.config/hsd-chezmoi/key.txt" --passphrase "${CHEZMOI_SOURCE_DIR}/key.txt.age"
    chmod 600 "${HOME}/.config/hsd-chezmoi/key.txt"
fi
