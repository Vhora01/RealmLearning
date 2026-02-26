//
//  PlusButtonView.swift
//  RealmLearning
//
//  Created by Prakash on 25/02/26.
//

import SwiftUI

struct PlusButtonView: View {
    @Binding var isOpenModel : Bool
    var body: some View {
        VStack {
            Spacer()
            Button {
                isOpenModel.toggle()
            } label: {
                VStack{
                    Image(systemName: "plus")
                        .font(.title)
                        .foregroundStyle(.white)
                }.padding()
                    .background(Color.pink)
                    .clipShape(.rect(cornerRadius: 30))
            }
        }
    }
}

#Preview {
    PlusButtonView(isOpenModel: .constant(false))
}
