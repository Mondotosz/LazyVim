-- Disabled: not currently using remote Neovim editing.
--
-- Options to evaluate if remote editing is needed in the future:
--
-- 1. Neovim 0.13+ native Remote-SSH (`:connect` / `:detach!`)
--    - Built directly into Neovim 0.13+: lets you connect to remote sessions,
--      detach with `:detach!` leaving Neovim running if SSH drops, and reconnect.
--    - Worth trying first once upgraded to Neovim 0.13+, before adding plugins.
--
-- 2. Remote Neovim directly over SSH + Zellij/tmux (or Mosh for flaky networks)
--    - Simplest and fastest when you can install Neovim + dotfiles on the remote
--      (e.g. via mise/nix/ansible). Zero proxy/RPC overhead and full LSP speed.
--
-- 3. remote-nvim.nvim (this plugin) — VS Code Remote-SSH / Devcontainer style
--    - Copies your local config and launches a headless Neovim server on the
--      remote host or devcontainer, connecting a local UI over SSH.
--    - If re-enabling this plugin, take time to configure:
--      * Lazy-loading via `cmd` (already added below) so it doesn't load on startup
--      * Picker integration: it defaults to telescope.nvim; check whether it now
--        supports snacks.picker / vim.ui.select so you don't need telescope back
--      * `remote.copy_dirs` (what config/data to sync) and `offline_mode` if the
--        remote host has restricted internet access
--      * Devcontainer CLI (`@devcontainers/cli`) if targeting containers
--
-- 4. remote-sshfs.nvim / system sshfs mount
--    - Mounts the remote directory locally via FUSE and uses your local Neovim.
--    - Easy setup for quick edits, but LSPs and git/grep can be slow over high
--      latency links because file I/O travels over SSH.
--
-- 5. distant.nvim
--    - Rust daemon (`distant`) running on the remote host with a Neovim client.
--    - Faster than sshfs for remote search/LSP, but requires installing the
--      `distant` binary on both ends and has less active ecosystem adoption.
--
-- 6. oil.nvim (oil-ssh://) or built-in netrw (scp://)
--    - Best for occasional single-file edits over SSH with zero remote setup.

return {
  "amitds1997/remote-nvim.nvim",
  enabled = false,
  version = "*",
  cmd = {
    "RemoteStart",
    "RemoteStop",
    "RemoteInfo",
    "RemoteCleanup",
    "RemoteConfigDel",
    "RemoteLog",
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-telescope/telescope.nvim",
  },
  config = true,
}
