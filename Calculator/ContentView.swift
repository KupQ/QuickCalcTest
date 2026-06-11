import SwiftUI
struct ContentView: View {
    @State private var display = "0"
    @State private var current: Double = 0
    @State private var op: String? = nil
    @State private var newInput = true
    let buttons = [["7","8","9","÷"],["4","5","6","×"],["1","2","3","-"],["C","0","=","+"]]
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red:0.05,green:0.05,blue:0.15), Color(red:0.1,green:0.1,blue:0.25)], startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            VStack(spacing: 12) {
                Spacer()
                Text(display).font(.system(size: 56, weight: .light, design: .monospaced)).foregroundColor(.white).frame(maxWidth: .infinity, alignment: .trailing).padding(.horizontal, 24).lineLimit(1).minimumScaleFactor(0.4)
                ForEach(buttons, id: \.self) { row in
                    HStack(spacing: 12) {
                        ForEach(row, id: \.self) { btn in
                            Button(action: { tap(btn) }) {
                                Text(btn).font(.title).frame(width: 72, height: 72)
                                    .background(btnColor(btn)).foregroundColor(.white).cornerRadius(36)
                            }
                        }
                    }
                }
            }.padding(.bottom, 32)
        }
    }
    func btnColor(_ b: String) -> Color {
        if "÷×-+=".contains(b) { return Color.orange }
        if b == "C" { return Color.gray }
        return Color(white: 0.2)
    }
    func tap(_ b: String) {
        if b == "C" { display = "0"; current = 0; op = nil; newInput = true; return }
        if "÷×-+".contains(b) { current = Double(display) ?? 0; op = b; newInput = true; return }
        if b == "=" {
            let val = Double(display) ?? 0
            switch op {
            case "+": display = fmt(current + val); case "-": display = fmt(current - val)
            case "×": display = fmt(current * val); case "÷": display = val != 0 ? fmt(current / val) : "Error"
            default: break }
            op = nil; newInput = true; return
        }
        if newInput { display = b; newInput = false } else { display += b }
    }
    func fmt(_ v: Double) -> String { v == Double(Int(v)) ? String(Int(v)) : String(format: "%.6g", v) }
}
