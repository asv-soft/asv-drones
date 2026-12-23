# Working with GBS

A ground base station (GBS) provides GNSS corrections and other ground-side data.
Asv.Drones integrates with [Asv.Drones.Gbs](https://github.com/asv-soft/asv-drones-gbs),
our ground base station service that communicates over MAVLink. Asv.Drones.Gbs lets
you monitor the base station from the same application you use to control vehicles.

Other MAVLink-compatible ground base station software can also connect to
Asv.Drones. Additional user interface controls may be required to display its data.

## Connect to a Ground Base Station

1. Open [Settings > Connection](settings.md#connections).
2. Create a new connection. A GBS is usually reached through a **TCP Client** connection.
3. Enter the address and port of the base station.

After the connection is established, the base station messages appear in
[Traffic Inspector](traffic-inspector.md):

![GBS packets in Traffic Inspector](asv-drones-packets.png)

The base station widget in [Flight Mode](flight-mode.md) shows the link quality, mode,
accuracy, and the number of satellites per constellation:

![GBS widget in flight mode](gbs-widget.png)
