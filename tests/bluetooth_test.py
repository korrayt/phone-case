import bluetooth
target_name = "CoreCase"
nearby_devices = bluetooth.discover_devices()
for bdaddr in nearby_devices:
    if target_name == bluetooth.lookup_name(bdaddr):
        print("Found CoreCase at", bdaddr)
