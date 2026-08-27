class BluetoothService {
    private val adapter: BluetoothAdapter? = BluetoothAdapter.getDefaultAdapter()
    fun connect(deviceName: String): BluetoothSocket? {
        val device = adapter?.bondedDevices?.find { it.name == deviceName }
        val uuid = device?.uuids?.first()?.uuid
        val socket = device?.createRfcommSocketToServiceRecord(uuid!!)
        socket?.connect()
        return socket
    }
}
