//
//  LocationPickerView.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//
import MapKit
import SwiftUI
import CoreLocation

struct LocationPickerView: View {
    @Environment(\.dismiss) var dismiss
    
    @StateObject private var locationManager = LocationManager()
    
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 17.3841, longitude: 78.4564), // Default Hyderabad
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    @State var selectedCoordinate: CLLocationCoordinate2D? = nil
    @State var selectedAddress: String = "Tap on map to select location"
    
    var onLocationPicked: (String, CLLocationCoordinate2D) -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            MapViewRepresentable(region: $region, selectedCoordinate: $selectedCoordinate) { coordinate in
                selectedCoordinate = coordinate
                fetchAddress(for: coordinate)
            }
        }
        .edgesIgnoringSafeArea(.top)
        
        VStack(spacing: 8) {
            Text("📍 \(selectedAddress)")
                .font(.headline)
                .padding(.horizontal)
                .multilineTextAlignment(.center)
                .animation(.easeInOut, value: selectedAddress)
            
            Button("Confirm Location") {
                if let coord = selectedCoordinate {
                    onLocationPicked(selectedAddress, coord)
                    dismiss()
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(selectedCoordinate == nil ? Color.gray : Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding(.horizontal)
            .disabled(selectedCoordinate == nil)
        }
        .padding()
        .background(.ultraThinMaterial)
    }
    
    private func fetchAddress(for coordinate: CLLocationCoordinate2D) {
        let location = CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
        CLGeocoder().reverseGeocodeLocation(location) { places, error in
            if let place = places?.first {
                let city = place.locality ?? "Unknown City"
                let country = place.country ?? ""
                selectedAddress = "\(city), \(country)"
            } else {
                selectedAddress = "Unable to get address"
            }
        }
    }
    
    struct MapViewRepresentable: UIViewRepresentable {
        @Binding var region: MKCoordinateRegion
        @Binding var selectedCoordinate: CLLocationCoordinate2D?
        var onTap: (CLLocationCoordinate2D) -> Void
        
        func makeUIView(context: Context) -> MKMapView {
            let mapView = MKMapView(frame: .zero)
            mapView.delegate = context.coordinator
            
            // Enable user location & gestures
            mapView.showsUserLocation = true
            mapView.isZoomEnabled = true
            mapView.isScrollEnabled = true
            
            // Add tap gesture recognizer
            let gesture = UITapGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.handleTap(_:)))
            mapView.addGestureRecognizer(gesture)
            
            return mapView
        }
        
        func updateUIView(_ uiView: MKMapView, context: Context) {
            // 👇 important: only set region initially, not every update
            if context.coordinator.shouldSetInitialRegion {
                uiView.setRegion(region, animated: true)
                context.coordinator.shouldSetInitialRegion = false
            }
            
            // Remove old pin
            uiView.removeAnnotations(uiView.annotations)
            
            // Add pin for selected coordinate
            if let coord = selectedCoordinate {
                let annotation = MKPointAnnotation()
                annotation.coordinate = coord
                uiView.addAnnotation(annotation)
            }
        }
        
        func makeCoordinator() -> Coordinator {
            Coordinator(onTap: onTap)
        }
        
        class Coordinator: NSObject, MKMapViewDelegate {
            var onTap: (CLLocationCoordinate2D) -> Void
            var shouldSetInitialRegion = true
            
            init(onTap: @escaping (CLLocationCoordinate2D) -> Void) {
                self.onTap = onTap
            }
            
            @objc func handleTap(_ gesture: UITapGestureRecognizer) {
                guard let mapView = gesture.view as? MKMapView else { return }
                let point = gesture.location(in: mapView)
                let coordinate = mapView.convert(point, toCoordinateFrom: mapView)
                onTap(coordinate)
            }
        }
    }
}
