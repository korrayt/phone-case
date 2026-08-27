class MainActivity : AppCompatActivity() {
    private lateinit var bluetoothService: BluetoothService
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        bluetoothService = BluetoothService()
        bluetoothService.connect("CoreCase")
    }
}
