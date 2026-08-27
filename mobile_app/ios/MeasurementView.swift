struct MeasurementView: View {
    @State var weight: Double = 0.0
    @State var temperature: Double = 0.0
    var body: some View {
        VStack {
            Text("Weight: \(weight, specifier: "%.1f") g")
            Text("Temperature: \(temperature, specifier: "%.1f") °C")
        }
    }
}
