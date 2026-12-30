# Numbers

| | MiddleClick 3.2.0 | Bloodclick 1.1.0 | |
|---|---|---|---|
| App on disk | 568 KB | 144 KB | 3.9× smaller |
| Program, Apple silicon part | 219 KB | 87 KB | 2.5× smaller |
| Memory (footprint) | 11.4 MB | 3.1 MB | 3.7× less |
| Resident memory | 67.6 MB | 9.0 MB | 7.5× less |
| CPU, trackpad untouched | about 0% | about 0% | same |
| CPU, over a minute of normal use | 95 ms | 48 ms | 2× less |
| Threads | 4 | 3 | |
| Linked libraries | 28 | 5 | |
| Source lines, without tests | 1,856 | 298 | 6.2× fewer |

Measured on December 30, 2026, on one Apple silicon Mac with macOS 27.2.1 and default MiddleClick settings,
with both programs running at once.

- **Memory:** `phys_footprint`, which is what Activity Monitor shows. MiddleClick had been open for about ten
  minutes and Bloodclick for one, so this isn't a fresh start for both.
- **CPU:** user and system time from `proc_pid_rusage` over one minute of ordinary trackpad use. Both
  handled the same touches. In the slices where nobody touched the trackpad, both used next to nothing.
- Memory and CPU are from 1.0.0. 1.1.0 added an icon and starting at login, which only runs on the first launch.
- **App size:** `du`. MiddleClick's app also holds an Intel version and an icon. The row for the program
  compares only the Apple silicon part.

MiddleClick does more: a menu, settings, taps, ignored apps, fast user switching and Intel Macs. Part of the
difference is that Bloodclick leaves those out, not the language.
