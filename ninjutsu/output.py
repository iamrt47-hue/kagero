"""Kaomoji + emoji terminal output formatter."""
from rich.console import Console
from rich.panel import Panel
from rich.table import Table
from rich import box

console = Console()

KAOMOJI = {
    "critical":  "(ノಠ益ಠ)ノ彡┻━┻",
    "high":      "(｀д´)",
    "medium":    "(・_・)",
    "low":       "(￣▽￣)",
    "info":      "(・ω・)",
    "success":   "(≧◡≦)ﾉ",
    "fail":      "(ノಠ益ಠ)ノ彡┻━┻",
    "stealth":   "🌙👻",
    "foothold":  "⛩️🔓",
    "lateral":   "🥷💨",
    "extraction":"🗡️✨",
    "rank_up":   "🎌✨",
    "scroll":    "📜",
}

NINJA_RANKS = [
    ("下忍",  "Shimo-shinobi",  "Novice"),
    ("中忍",  "Chu-shinobi",    "Journeyman"),
    ("上忍",  "Jo-shinobi",     "Master"),
    ("忍頭",  "Shinobugashira", "Grandmaster"),
]

def banner():
    art = r"""
    ╔══════════════════════════════════════════════╗
    ║   🥷  K A G E R O  v0.1.0                  ║
    ║   陽炎 — The Art of the Mirage             ║
    ║   「月在水面、不留痕跡」                    ║
    ║   "The moon on water leaves no trace"       ║
    ╚══════════════════════════════════════════════╝
    """
    console.print(Panel(art, box=box.DOUBLE, border_style="bright_magenta"))

def status(msg, level="info"):
    icon = KAOMOJI.get(level, KAOMOJI["info"])
    color = {
        "critical": "bold red",
        "high": "red",
        "medium": "yellow",
        "low": "dim",
        "info": "cyan",
        "success": "bold green",
        "fail": "bold red",
        "stealth": "bright_blue",
        "foothold": "bold magenta",
        "lateral": "bright_cyan",
    }.get(level, "cyan")
    console.print(f"  {icon}  [bold {color}]{msg}[/]")

def result_table(rows):
    table = Table(box=box.SIMPLE_HEAVY, show_header=True, header_style="bold magenta")
    table.add_column("Status / 状態", width=12)
    table.add_column("Target / 目標", width=20)
    table.add_column("Detail / 詳細", width=40)
    table.add_column("Severity / 重大度", width=14)
    for r in rows:
        icon = KAOMOJI.get(r.get("level", "info"), KAOMOJI["info"])
        table.add_row(icon, r["target"], r["detail"], r.get("level", "info"))
    console.print(table)

def rank_up(current, next_rank):
    console.print(Panel(
        f"[bold magenta]🎌 RANK UP! / 昇格![/]\n\n"
        f"  {current}  ->  [bold bright_magenta]{next_rank}[/]\n\n"
        f"  {KAOMOJI['rank_up']}  「刀が研がれる」 The blade sharpens.",
        title="Promotion / 昇格",
        border_style="magenta",
        box=box.DOUBLE,
    ))   
