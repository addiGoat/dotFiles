local scripts = {
    {
        bind = "SUPER + P",
        name = "palette-launcher"
    },
    {
        bind = "SUPER + L",
        name = "launch"
    },
    {
        bind = "SUPER + X",
        name = "power"
    },
    {
        bind = "SUPER + S",
        name = "replay"
    },
}

local rofi_script_dir = "$HOME/.config/rofi/scripts"

for _, script in ipairs(scripts) do
    hl.bind(script.bind, hl.dsp.exec_cmd(rofi_script_dir .. "/" .. script.name))
end

-- rofi layer rule

hl.layer_rule({
    match = {
        namespace = "rofi",
    },
    no_anim = true,
})
