require "nvchad.options"

-- add yours here!

local opt = vim.opt

opt.relativenumber = true
opt.wrap = true

vim.diagnostic.config({
  -- Matikan teks panjang di samping kode agar layar tetap rapi
  virtual_text = false,
  -- Atur jendela popup saat mengecek error agar otomatis turun baris (wrap)
  float = {
    border = "rounded",
    source = true,
    max_width = 80, -- Batasi lebar maksimal agar tidak melebar keluar layar
  },
})
-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
