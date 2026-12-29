# Safety and recovery policy

Before any firmware operation, record:
- Exact CECH model.
- Current firmware (not minimum factory firmware).
- OFW, CFW or HEN state.
- Confirmed flash type.
- Blu-ray logic board, Wi-Fi and Bluetooth state.
- Whether XMB and Recovery/Safe Mode are accessible.
- Exact error codes and symptoms.

Stop if:
- A dump fails validation or has an unexpected size.
- The tool detects a different flash type or an incompatible model.
- An unexpected Safe Mode, RSOD, YLOD, reboot loop or power fault occurs.
- The PUP version or variant does not match the guide.

Never:
- Use another console's flash dump.
- Force a firmware downgrade without verifying minimum firmware and the supported method.
- Use NoBD just because the optical pickup cannot read discs.
- Power off during an active flash write.
- Install a random PUP to escape a recovery loop.

If flash corruption, persistent RSOD, board damage or a Blu-ray controller fault is suspected, stop software work and seek appropriate hardware diagnosis.
