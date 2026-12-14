"""Erzeugt die Erfolgsmusik assets/audio/success.mp3 selbst (keine fremden Rechte)."""
import subprocess, wave
import numpy as np

SR = 44100
# Fröhliche aufsteigende Melodie in C-Dur: (Frequenz, Beginn, Dauer)
C, E, G, C2, E2, G2 = 523.25, 659.25, 783.99, 1046.5, 1318.5, 1568.0
notes = [(C, 0.0, .18), (E, .16, .18), (G, .32, .18), (C2, .48, .22),
         (G, .76, .14), (C2, .90, .14), (E2, 1.04, .14), (G2, 1.20, .9)]
out = np.zeros(int(SR * 2.4))
for f, t0, d in notes:
    t = np.arange(int(SR * (d + .25))) / SR
    env = np.minimum(t / .01, 1) * np.exp(-3.0 * t / (d + .25))
    w = (np.sin(2*np.pi*f*t) + .3*np.sin(4*np.pi*f*t) + .1*np.sin(6*np.pi*f*t)) * env
    i = int(t0 * SR); out[i:i+len(w)] += w
out *= 0.8 / np.abs(out).max()
with wave.open('/tmp/success.wav', 'wb') as f:
    f.setnchannels(1); f.setsampwidth(2); f.setframerate(SR)
    f.writeframes((out * 32767).astype('<i2').tobytes())
subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', '/tmp/success.wav',
                '-b:a', '96k', 'assets/audio/success.mp3'], check=True)
