#!/usr/bin/env python3
import time
import json

def get_stats():
    with open('/proc/stat', 'r') as f:
        return {l.split()[0]: [int(x) for x in l.split()[1:]] for l in f if l.startswith('cpu')}

def calculate_usage(s1, s2):
    usage = {}
    for cpu in s1:
        if cpu == 'cpu': continue
        idle1, total1 = s1[cpu][3], sum(s1[cpu])
        idle2, total2 = s2[cpu][3], sum(s2[cpu])
        diff_idle = idle2 - idle1
        diff_total = total2 - total1
        usage[cpu] = round(100 * (diff_total - diff_idle) / diff_total) if diff_total != 0 else 0
    return usage

s1 = get_stats()
time.sleep(0.5)
s2 = get_stats()
usage = calculate_usage(s1, s2)

# Sort cores numerically
sorted_cores = sorted(usage.keys(), key=lambda x: int(x[3:]))
tooltip = "<b>Per-Core Usage:</b>\n"
for core in sorted_cores:
    tooltip += f"{core.upper()}: {usage[core]}%\n"

total_usage = round(sum(usage.values()) / len(usage))

print(json.dumps({
    "text": f" {total_usage}%",
    "tooltip": tooltip.strip()
}))
