vim.pack.add({"https://github.com/AntonVanAssche/music-controls.nvim"})

  require('music-controls').setup {
    default_player = 'spotify',
  }
