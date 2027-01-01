#!/usr/bin/env python3
"""Generate the royalty-free Darija music/SFX pack (synthesized, no samples).
Usage: python3 generer-sfx.py [output-dir]  then import in Concat > Audio."""
import math, random, struct, sys, wave
from pathlib import Path
SR = 44100
random.seed(7)
out = Path(sys.argv[1] if len(sys.argv) > 1 else "concat-musique-sfx-darija")
out.mkdir(parents=True, exist_ok=True)

def save(name, samples):
    peak = max(1e-6, max(abs(s) for s in samples))
    samples = [s / peak * 0.89 for s in samples]
    with wave.open(str(out / name), "wb") as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR)
        w.writeframes(b"".join(struct.pack("<h", int(max(-1, min(1, s)) * 32767)) for s in samples))
    print(name)

def tone(dur, f0, f1, env="exp", vol=1):
    n = int(SR * dur); ph = 0; r = []
    for i in range(n):
        f = f0 + (f1 - f0) * (i / n); ph += 2 * math.pi * f / SR
        e = math.exp(-3 * i / n) if env == "exp" else math.sin(math.pi * i / n)
        r.append(math.sin(ph) * e * vol)
    return r

def noise(dur, lp0, lp1, env="sin"):
    n = int(SR * dur); y = 0; r = []
    for i in range(n):
        a = lp0 + (lp1 - lp0) * (i / n); y += a * (random.uniform(-1, 1) - y)
        e = math.sin(math.pi * i / n) if env == "sin" else math.exp(-2.5 * i / n)
        r.append(y * e * 2)
    return r

def mix(*tracks):
    n = max(len(t) for t in tracks); r = [0] * n
    for t in tracks:
        for i, s in enumerate(t): r[i] += s
    return r

save("01-whoosh.wav", noise(0.6, 0.02, 0.5))
save("02-whoosh-rapide.wav", noise(0.35, 0.05, 0.8))
save("03-impact.wav", mix(tone(0.7, 120, 40), noise(0.25, 0.6, 0.05, "exp")))
save("04-bass-hit.wav", tone(0.9, 90, 35))
save("05-riser.wav", mix(tone(1.2, 200, 1200, "sin", 0.7), noise(1.2, 0.01, 0.3)))
save("06-pop.wav", tone(0.18, 600, 200))
save("07-ding-succes.wav", mix(tone(0.8, 880, 880), tone(0.8, 1320, 1320, "exp", 0.5)))
save("08-notification.wav", mix(tone(0.5, 1046, 1046), [0] * int(SR * 0.12) + tone(0.5, 1568, 1568)))
save("09-click.wav", noise(0.08, 0.9, 0.3, "exp"))
save("10-musique-energie-120bpm.wav", sum([[0] * int(SR * 0.5 * i) + tone(0.45, f, f, "exp", 0.6) for i, f in enumerate([220, 261.6, 329.6, 440, 329.6, 261.6, 220, 196])], []))
save("11-musique-douce.wav", sum([[0] * int(SR * 0.8 * i) + tone(0.9, f, f, "sin", 0.5) for i, f in enumerate([261.6, 329.6, 392, 523.3, 392, 329.6])], []))
save("12-transition-swoosh.wav", noise(0.8, 0.01, 0.6))
