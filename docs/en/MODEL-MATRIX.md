# PS3 model matrix — CFW, HEN and flash type

This is an orientation document, not a substitute for checking the exact CECH model and current tool compatibility.

| Family | Models | General path | Required check |
|---|---|---|---|
| FAT | CECHA–CECHQ | Traditional CFW is generally supported on retail FAT models | Exact model, flash type, firmware and board state |
| Slim | CECH-20xx | CFW-compatible | Current firmware and minimum factory firmware |
| Slim | CECH-21xx | CFW-compatible | Current firmware and minimum factory firmware |
| Slim | CECH-25xx | Conditional CFW support | Verify minimum factory firmware with MinVerChk / a current compatibility checker |
| Slim | CECH-30xx | HEN, not traditional software CFW | Exact firmware/HFW |
| Super Slim | CECH-40xx / 42xx / 43xx | HEN, not traditional software CFW | Exact revision and storage type; some have eMMC |

## NAND, NOR and eMMC
- FAT models CECHA/B/C/E/G use NAND; later FAT revisions may use NOR.
- Slim and Super Slim models generally use NOR, but eMMC variants exist in some Super Slims.
- Confirm the flash type using a reliable model chart and the tool's own detection. Never guess.
- The original CECHG04 case uses NAND.

## CFW eligibility
Current firmware alone does not determine CFW eligibility. CECH-25xx requires an individual minimum-firmware check. The minimum factory firmware is not the currently installed firmware.

Sources:
- https://consolemods.org/wiki/PS3:Getting_Started
- https://consolemods.org/wiki/PS3:Installing_CFW
- https://www.psx-place.com/resources/ps3xploit-flash-writer-4-93-hfw-req.1691/
