import os
import shutil
import subprocess
from argparse import ArgumentParser
from dataclasses import dataclass
from pathlib import Path

HOME = Path.home()
THEME_FILE = Path(__file__).parent / "current_theme"
CURRENT_THEME = THEME_FILE.open().read().strip()


@dataclass(frozen=True, slots=True)
class Theme:
    alacritty: str
    nvim: str
    hypr: str
    helix: str
    qutebrowser: str
    eza: str
    waybar: str
    fish_config: str


class Paths:
    alacritty = HOME / ".config/alacritty/alacritty.toml"
    nvim = HOME / ".config/nvim/lua/current_theme.lua"
    hypr = HOME / ".config/hypr/hyprland.lua"
    helix = HOME / ".config/helix/config.toml"
    qutebrowser = HOME / ".config/qutebrowser/current_theme"
    eza = HOME / ".config/eza"
    waybar = HOME / ".config/waybar/style.css"


THEMES = {
    "selenized-dark": Theme(
        alacritty="selenized-dark",
        nvim="base16-selenized-dark",
        hypr="selenized-dark",
        helix="selenized-dark",
        qutebrowser="selenized-dark",
        eza="selenized-dark",
        waybar="selenized-dark",
        fish_config="selenized",
    ),
    "catppuccin-latte": Theme(
        alacritty="catppuccin_latte",
        nvim="catppuccin-latte",
        hypr="catppuccin-latte",
        helix="catppuccin_latte",
        qutebrowser="catppuccin-latte",
        eza="catppuccin-latte",
        waybar="catppuccin-latte",
        fish_config="Catppuccin Latte",
    ),
    "catppuccin-mocha": Theme(
        alacritty="catppuccin_mocha",
        nvim="catppuccin-mocha",
        hypr="catppuccin-mocha",
        helix="catppuccin_mocha",
        qutebrowser="catppuccin-mocha",
        eza="catppuccin-mocha",
        waybar="catppuccin-mocha",
        fish_config="Catppuccin Mocha",
    ),
    "carbonfox": Theme(
        alacritty="carbonfox",
        nvim="carbonfox",
        hypr="carbonfox",
        helix="carbonfox",
        qutebrowser="carbonfox",
        eza="carbonfox",
        waybar="carbonfox",
        fish_config="carbonfox",
    ),
}


def replace(path, old, new):
    path.write_text(path.read_text().replace(old, new))


def fish(command, *args, input=None):
    subprocess.run(
        ["fish", "-c", command, "--", *args],
        input=input,
        text=True,
        check=True,
    )


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("theme", choices=THEMES.keys())
    args = parser.parse_args()

    if not THEME_FILE.exists():
        parser.error(f"current theme file does not exist: {THEME_FILE}")

    old = THEMES[THEME_FILE.read_text().strip()]
    new = THEMES[args.theme]

    replace(Paths.alacritty, old.alacritty, new.alacritty)
    replace(Paths.nvim, old.nvim, new.nvim)
    replace(Paths.hypr, old.hypr, new.hypr)
    replace(Paths.helix, old.helix, new.helix)
    replace(Paths.qutebrowser, old.qutebrowser, new.qutebrowser)
    replace(Paths.waybar, old.waybar, new.waybar)

    # Copy eza theme file
    shutil.copy(Paths.eza / f"{new.eza}.yml", Paths.eza / "theme.yml")

    # Update fish theme
    fish('fish_config theme save "$argv[1]"', new.fish_config, input="y\n")
    fish("set -U hydro_color_git $fish_color_host_remote")

    # Update running nvim instances
    if runtime_dir := os.environ.get("XDG_RUNTIME_DIR"):
        for server in Path(runtime_dir).glob("nvim.*"):
            subprocess.run(
                [
                    "nvim",
                    "--server",
                    server,
                    "--remote-send",
                    f":colorscheme {new.nvim}<CR>",
                ]
            )

    # Update qutebrowser instances
    if (
        subprocess.run(
            ["pgrep", "-x", "qutebrowser"],
            stdout=subprocess.DEVNULL,
        ).returncode
        == 0
    ):
        subprocess.run(["qutebrowser", ":config-source"])

    THEME_FILE.write_text(args.theme + "\n")
