# Lualine Integration Example

This example shows how to integrate vocal.nvim with lualine.nvim.

## Basic Setup

Add the vocal component to your lualine configuration:

```lua
require('lualine').setup({
  sections = {
    lualine_x = { 'vocal', 'encoding', 'fileformat', 'filetype' },
  }
})
```

## Complete Example

Here's a complete configuration example including both vocal.nvim and lualine:

```lua
-- Setup vocal.nvim first
require('vocal').setup({
  recording_dir = os.getenv('HOME') .. '/recordings',
  delete_recordings = true,
  keymap = '<leader>v',
  local_model = {
    model = 'base',
    path = '~/whisper',
  },
})

-- Then setup lualine with vocal component
require('lualine').setup({
  options = {
    theme = 'auto',
    component_separators = '|',
    section_separators = '',
  },
  sections = {
    lualine_a = {'mode'},
    lualine_b = {'branch', 'diff', 'diagnostics'},
    lualine_c = {'filename'},
    lualine_x = {'vocal', 'encoding', 'fileformat', 'filetype'},
    lualine_y = {'progress'},
    lualine_z = {'location'}
  },
})
```

## How It Works

When you start recording with `:Vocal` or your configured keymap, the lualine component will:
- Display a recording indicator: `󰑊 00:00`
- Update the duration every second
- Disappear when recording stops

The component only shows when actively recording, so it won't take up space in your statusline when not in use.

## Customizing the Component

You can customize the vocal component like any other lualine component:

```lua
require('lualine').setup({
  sections = {
    lualine_x = {
      {
        'vocal',
        color = { fg = '#ff9e64' },  -- Custom color
      },
      'encoding',
      'fileformat',
      'filetype'
    },
  }
})
```

## Troubleshooting

If the component doesn't appear:
1. Make sure vocal.nvim is properly installed and loaded
2. Verify that lualine.nvim is installed and configured
3. Check that both plugins are loaded before configuring lualine
4. Try starting a recording with `:Vocal` to see if the indicator appears
