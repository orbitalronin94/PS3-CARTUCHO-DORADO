# CFW routes by current firmware

Only use these routes after confirming the exact CECH model is compatible with traditional CFW.

- **3.55 or lower:** a compatible retail CFW can generally be installed directly as a local firmware update.
- **3.56–4.91:** use only a flash-patching tool that explicitly supports the exact firmware version. Tool availability and supported ranges change; verify the current guide.
- **4.92:** use PS3 Toolset/bgtoolset only if the service currently supports the version. Do not use the 4.93 Flash Writer here.
- **4.93:** the documented Evilnat path uses HFW 4.93.1 and the 4.93 Flash Writer, followed by a compatible CEX CFW on a retail CEX console.
- **Above 4.93 or unsupported versions:** stop until a verified method is documented.

Before patching:
1. Confirm model and minimum firmware compatibility.
2. Confirm current firmware and CEX/DEX state.
3. Identify NAND/NOR/eMMC.
4. Prepare a working USB controller and stable power.
5. Make a full flash dump and validate it before writing.
6. Follow the exact model/flash-specific guide.

For a retail CEX console, use the matching CEX CFW variant. Do not select PEX, D-PEX, DEX, NoBD or NoBT without a documented technical reason.

Sources:
- https://consolemods.org/wiki/PS3:Installing_CFW
- https://consolemods.org/wiki/PS3:PS3_Toolset
- https://www.psx-place.com/resources/ps3xploit-flash-writer-4-93-hfw-req.1691/
