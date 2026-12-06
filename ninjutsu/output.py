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
    ╔══════════════════════════════════════╗
    ║   🥷  N I N J U T S U  v0.1.0       ║
    ║   忍術 — The Way of the Cyber Ninja  ║
    ╚══════════════════════════════════════╝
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
    table.add_column("Status", width=10)
    table.add_column("Target", width=20)
    table.add_column("Detail", width=40)
    table.add_column("Severity", width=12)
    for r in rows:
        icon = KAOMOJI.get(r.get("level", "info"), KAOMOJI["info"])
        table.add_row(icon, r["target"], r["detail"], r.get("level", "info"))
    console.print(table)

def rank_up(current, next_rank):
    console.print(Panel(
        f"[bold magenta]🎌 RANK UP![/]\n\n"
        f"  {current}  ->  [bold bright_magenta]{next_rank}[/]\n\n"
        f"  {KAOMOJI['rank_up']}  The path narrows. Your blade sharpens.",
        title="Promotion",
        border_style="magenta",
        box=box.DOUBLE,
    ))
