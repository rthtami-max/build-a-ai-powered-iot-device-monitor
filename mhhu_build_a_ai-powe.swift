import Foundation
import CoreLocation
import CoreBluetooth

// IoT Device Model
struct IoTDevice: Identifiable {
    let id = UUID()
    var deviceName: String
    var deviceType: String
    var sensorData: [SensorReading]
}

// Sensor Reading Model
struct SensorReading: Identifiable {
    let id = UUID()
    var sensorType: String
    var readingValue: Double
    var readingUnits: String
    var timestamp: Date
}

// AI Model for Anomaly Detection
class AnomalyDetector {
    func detectAnomalies(in readings: [SensorReading]) -> [SensorReading] {
        // TO DO: Implement AI-powered anomaly detection algorithm
        return readings.filter { $0.readingValue > 100 } // Temporal implementation
    }
}

// IoT Device Monitor
class IoTDeviceMonitor {
    var devices: [IoTDevice] = []
    let detector = AnomalyDetector()

    func addDevice(_ device: IoTDevice) {
        devices.append(device)
    }

    func monitorDevices() {
        for device in devices {
            for reading in device.sensorData {
                if detector.detectAnomalies(in: [reading]).count > 0 {
                    print("Anomaly detected in \(device.deviceName) - \(reading.sensorType): \(reading.readingValue) \(reading.readingUnits)")
                } else {
                    print("No anomalies detected in \(device.deviceName) - \(reading.sensorType)")
                }
            }
        }
    }
}

// Test Case
let monitor = IoTDeviceMonitor()

let device1 = IoTDevice(deviceName: "Temperature Sensor", deviceType: "Temperature", sensorData: [
    SensorReading(sensorType: "Temperature", readingValue: 25.0, readingUnits: "°C", timestamp: Date()),
    SensorReading(sensorType: "Temperature", readingValue: 100.5, readingUnits: "°C", timestamp: Date().addingTimeInterval(-3600)),
    SensorReading(sensorType: "Temperature", readingValue: 30.0, readingUnits: "°C", timestamp: Date().addingTimeInterval(-7200))
])

let device2 = IoTDevice(deviceName: "Humidity Sensor", deviceType: "Humidity", sensorData: [
    SensorReading(sensorType: "Humidity", readingValue: 60.0, readingUnits: "%", timestamp: Date()),
    SensorReading(sensorType: "Humidity", readingValue: 50.0, readingUnits: "%", timestamp: Date().addingTimeInterval(-3600)),
    SensorReading(sensorType: "Humidity", readingValue: 70.0, readingUnits: "%", timestamp: Date().addingTimeInterval(-7200))
])

monitor.addDevice(device1)
monitor.addDevice(device2)

monitor.monitorDevices()