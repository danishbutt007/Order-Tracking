//
//  FulfillmentSelectionView.swift
//  Order Tracking
//
//  Created by ibsol_mac on 02/03/2026.
//
import SwiftUI

struct FulfillmentSelectionView: View {
    @State private var viewModel = FulfillmentViewModel()
    @State private var navigateToMenu = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("How would you like your order?")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                HStack(spacing: 16) {
                    FulfillmentOptionCard(
                        title: "Pickup",
                        icon: "bag.fill",
                        isSelected: viewModel.selectedType == .pickup
                    ) {
                        viewModel.selectedType = .pickup
                    }
                    
                    FulfillmentOptionCard(
                        title: "Delivery",
                        icon: "bicycle",
                        isSelected: viewModel.selectedType == .delivery
                    ) {
                        viewModel.selectedType = .delivery
                    }
                }
                .padding(.horizontal)
                
//                if viewModel.selectedType == .delivery {
//                    AddressInputView(
//                        address: $viewModel.deliveryAddress,
//                        isConfirmed: $viewModel.isAddressConfirmed
//                    )
//                    .transition(.move(edge: .bottom).combined(with: .opacity))
//                }
                
                Spacer()
                
                Button("Continue") {
                    navigateToMenu = true
                }
                .buttonStyle(.borderedProminent)
                .disabled(!viewModel.canProceed)
                .padding(.bottom)
            }
            .padding(.top, 40)
            .animation(.easeInOut, value: viewModel.selectedType)
//            .navigationDestination(isPresented: $navigateToMenu) {
//                MainTabView()
//            }
        }
    }
}
