>> 使用

>>> 初始化

为了避免与默认状态下的 chezmoi 使用产生冲突，因此指定其他位置进行初始化。

    chezmoi \
        --config-path ~/.config/hsd-chezmoi/chezmoi.toml \
        --source ~/.local/share/hsd-chezmoi \
        --persistent-state ~/.config/hsd-chezmoi/chezmoistate.boltdb \
        --cache ~/.cache/hsd-chezmoi \
        init --apply [仓库链接]

>>> 后续使用

使用包装脚本 `hsdc` 代替 `chezmoi` 命令。

>> 调试

>>> 手动构建镜像

    podman build -t hsd-dev -f .devcontainer/Dockerfile .devcontainer

>>> 进入调试环境

    podman run --rm -it -v "$PWD:/root/.local/share/hsd-chezmoi:Z" hsd-dev bash
