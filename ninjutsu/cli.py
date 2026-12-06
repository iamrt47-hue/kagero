"""Main CLI entry."""
import click
import yaml
from pathlib import Path
from .output import banner, status, result_table, console, KAOMOJI, rank_up
from .ranks import load_state, current_rank, record_engagement
from .engine import recon, scan, exploit, k8s, report

CONFIG_PATH = Path.home() / "ninjutsu" / "ninjutsu" / "config.yaml"

def load_config():
    if CONFIG_PATH.exists():
        return yaml.safe_load(CONFIG_PATH.read_text())
    return {"lab": {"targets": []}}

@click.group()
def main():
    """Ninjutsu - The Way of the Cyber Ninja / 忍術"""
    banner()
    state = load_state()
    rank = current_rank(state)
    console.print(f"  [dim]Rank / 段位:[/] [bold magenta]{rank['jp']}[/] {rank['name']}")
    console.print(f"  [dim]Engagements / 任務: {state['engagements']}  |  K8s: {state['k8s_exploits']}[/]")
    console.print()

@main.command("recon")
@click.argument("target")
def recon_cmd(target):
    """Kage / 影 - Shadow Recon."""
    status("Phase / 段階: 影 (Kage) - Shadow Recon", "stealth")
    results = recon.run_nmap_recon(target)
    if results:
        result_table(results)
    promotion = record_engagement()
    if promotion:
        rank_up(current_rank(load_state())["jp"], f"{promotion['jp']} {promotion['name']}")

@main.command()
@click.argument("target")
@click.option("--ports", default=None)
def stealth(target, ports):
    """Shinobi-ashi / 忍び足 - Stealth Scan."""
    status("Phase / 段階: 忍び足 (Shinobi-ashi) - Silent Steps", "stealth")
    port_list = [int(p) for p in ports.split(",")] if ports else None
    results = scan.stealth_scan(target, port_list)
    if results:
        result_table(results)
    promotion = record_engagement()
    if promotion:
        rank_up(current_rank(load_state())["jp"], f"{promotion['jp']} {promotion['name']}")

@main.command()
@click.argument("url")
def nikto(url):
    """Doku / 毒 - Web Exploitation."""
    status("Phase / 段階: 毒 (Doku) - Poison", "info")
    results = exploit.nikto_scan(url)
    if results:
        result_table(results)
    promotion = record_engagement()
    if promotion:
        rank_up(current_rank(load_state())["jp"], f"{promotion['jp']} {promotion['name']}")

@main.command("k8s_hunt")
@click.argument("target", default="10.10.0.10")
def k8s_hunt(target):
    """K8s Attack Surface / コンテナ侵入."""
    status("Phase / 段階: K8s - Container Infiltration / コンテナ侵入", "stealth")
    results = k8s.kube_hunter(target)
    results += k8s.misconfig_check()
    if results:
        result_table(results)
    promotion = record_engagement(is_k8s=True)
    if promotion:
        rank_up(current_rank(load_state())["jp"], f"{promotion['jp']} {promotion['name']}")

@main.command()
@click.argument("target")
@click.option("--findings-file", default=None)
def scroll(target, findings_file):
    """Tsuki / 月 - Report & Extraction."""
    status("Phase / 段階: 月 (Tsuki) - Extraction / 離脱", "info")
    findings = []
    if findings_file and Path(findings_file).exists():
        import json
        findings = json.loads(Path(findings_file).read_text())
    state = load_state()
    rank = current_rank(state)
    path = report.generate_report(target, findings, rank["jp"])
    promotion = record_engagement()
    if promotion:
        rank_up(rank["jp"], f"{promotion['jp']} {promotion['name']}")

@main.command("status")
def status_cmd():
    """Show rank / 段位表示."""
    state = load_state()
    rank = current_rank(state)
    console.print(f"\n  [bold]Rank / 段位:[/] {rank['jp']} - {rank['name']}")
    console.print(f"  [dim]Engagements / 任務: {state['engagements']}  |  K8s / コンテナ: {state['k8s_exploits']}[/]")
    console.print()
    from .ranks import RANKS
    for r in RANKS:
        marker = "[UNLOCKED]" if r["id"] == state["rank"] else "[locked]"
        console.print(f"  {marker}  {r['jp']}  {r['name']:20s}  (min {r['min_engagements']} eng, {r['min_k8s']} k8s)")
    console.print()

@main.command()
def scrolls():
    """List scrolls / 巻物一覧."""
    scroll_dir = Path.home() / "ninjutsu" / "scrolls"
    if not scroll_dir.exists():
        console.print("  No scrolls / 巻物なし")
        return
    for f in sorted(scroll_dir.glob("*.md")):
        console.print(f"  [scroll] {f.name}")

if __name__ == "__main__":
    main()   
