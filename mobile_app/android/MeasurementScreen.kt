@Composable
fun MeasurementScreen(weight: String, temperature: String) {
    Column {
        Text("Weight:  g", fontSize = 24.sp)
        Text("Temperature:  °C", fontSize = 24.sp)
    }
}
