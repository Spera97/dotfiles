-- j/k: next / previous image in the folder
swayimg.viewer.on_key("j", function() swayimg.viewer.open("next") end)
swayimg.viewer.on_key("k", function() swayimg.viewer.open("prev") end)

-- scroll wheel zooms instead of panning
swayimg.viewer.on_scroll(function(keymod, horizontal, vertical)
  local s = swayimg.viewer.scale
  if vertical > 0 then
    swayimg.viewer.scale = s * 1.1
  elseif vertical < 0 then
    swayimg.viewer.scale = s / 1.1
  end
end)

-- numpad + zooms in (numpad - already works by default)
swayimg.viewer.on_key("KP_Add", function()
  swayimg.viewer.scale = swayimg.viewer.scale * 1.1
end)

-- temporarily: show any unbound key's name in the status overlay,
-- so we can find the exact name swayimg gives the numpad keys
swayimg.viewer.on_unassigned_key(function(key)
  swayimg.text.status = "key: " .. key
end)


-- transparent bg
swayimg.viewer.set_window_background(0x80000000)
