"""Rank state machine."""
import json
from pathlib import Path

RANKS = [
    {"id": "shimo",  "jp": "下忍", "name": "Shimo-shinobi",  "min_engagements": 0,  "min_k8s": 0},
    {"id": "chu",    "jp": "中忍", "name": "Chu-shinobi",    "min_engagements": 3,  "min_k8s": 0},
    {"id": "jo",     "jp": "上忍", "name": "Jo-shinobi",     "min_engagements": 8,  "min_k8s": 1},
    {"id": "shinobugashira", "jp": "忍頭", "name": "Shinobugashira", "min_engagements": 15, "min_k8s": 3},
]

STATE_FILE = Path.home() / "ninjutsu" / ".rank_state.json"

def load_state():
    if STATE_FILE.exists():
        return json.loads(STATE_FILE.read_text())
    return {"rank": "shimo", "engagements": 0, "k8s_exploits": 0}

def save_state(state):
    STATE_FILE.write_text(json.dumps(state, indent=2))

def current_rank(state):
    for r in RANKS:
        if r["id"] == state["rank"]:
            return r
    return RANKS[0]

def check_promotion(state):
    for i, r in enumerate(RANKS):
        if r["id"] == state["rank"]:
            if i + 1 < len(RANKS):
                nxt = RANKS[i + 1]
                if (state["engagements"] >= nxt["min_engagements"]
                    and state["k8s_exploits"] >= nxt["min_k8s"]):
                    return nxt
            return None
    return None

def record_engagement(is_k8s=False):
    state = load_state()
    state["engagements"] += 1
    if is_k8s:
        state["k8s_exploits"] += 1
    save_state(state)
    return check_promotion(state)
