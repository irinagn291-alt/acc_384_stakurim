import Foundation
import SwiftUI
import WidgetKit

struct qV4: Codable, Identifiable {
 var id:Int; var prompt:String; var options:[String]; var answer:Int; var explanation:String
}
struct tF2: Codable, Identifiable {
 var id:Int; var title:String; var definition:String
}
struct kR9: Codable, Identifiable {
 var id:Int; var level:Int; var title:String; var paragraphs:[String]; var takeaway:String
 var diagram:String; var questions:[qV4]
}
struct cJ7: Codable {
 var language:String; var ui:[String:String]; var lessons:[kR9]; var terms:[tF2]
 static func z4(_ h:String? = nil, in b:Bundle = .main) throws -> cJ7 {
   let a=h ?? b.preferredLocalizations.first ?? Locale.preferredLanguages.first ?? "en"
   let v=a.hasPrefix("de") ? "de" : a.hasPrefix("fr") ? "fr" : a.hasPrefix("pt") ? "pt-BR" : "en"
   guard let u=b.url(forResource:"Course-\(v)",withExtension:"json") else { throw CocoaError(.fileNoSuchFile) }
   return try JSONDecoder().decode(cJ7.self,from:Data(contentsOf:u))
 }
 func w(_ s:String)->String {ui[s] ?? s}
 func n4(_ d:Date = Date())->kR9 {
   let v=Calendar.current.ordinality(of:.day,in:.era,for:d) ?? 1
   return lessons[(v-1)%lessons.count]
 }
}

struct pM8: Codable, Equatable {
 var completed:Set<Int> = []
 var scores:[String:Int] = [:]
 var days:Set<String> = []
 var passed:Date? = nil
 static func x3(_ d:Date, calendar:Calendar = .current)->String {
   let a=calendar.dateComponents([.year,.month,.day],from:d)
   return String(format:"%04d-%02d-%02d",a.year ?? 0,a.month ?? 0,a.day ?? 0)
 }
 func j4(_ now:Date=Date(),calendar:Calendar = .current)->Int {
   var d=calendar.startOfDay(for:now)
   if !days.contains(Self.x3(d,calendar:calendar)) { d=calendar.date(byAdding:.day,value:-1,to:d)! }
   var n=0
   while days.contains(Self.x3(d,calendar:calendar)) {
     n += 1; d=calendar.date(byAdding:.day,value:-1,to:d)!
   }
   return n
 }
 mutating func u6(_ b:pM8) {
   completed.formUnion(b.completed.filter{(0..<12).contains($0)})
   days.formUnion(b.days)
   for (k,v) in b.scores {scores[k]=max(scores[k] ?? 0,v)}
   if let d=b.passed {passed=passed.map{min($0,d)} ?? d}
 }
 mutating func e8(_ lesson:Int?, _ score:Int,at d:Date=Date()) {
   days.insert(Self.x3(d));let s=lesson.map{"lesson-\($0)"} ?? "exam"
   scores[s]=max(scores[s] ?? 0,score)
   if let n=lesson,score==2,(0..<12).contains(n) {completed.insert(n)}
   if lesson==nil,score>=10,completed.count==12,passed==nil {passed=d}
 }
}

enum vP6 {
 #if DEBUG
 static let group: String? = nil
 #else
 static let group="group.com.learn2earn.app-def6ac29c514"
 #endif
 static let container="iCloud.com.learn2earn.app-def6ac29c514"
 static let lime=Color(red:0,green:231/255,blue:1/255)
 static let ink=Color(red:15/255,green:15/255,blue:15/255)
 static let panel=Color(red:30/255,green:30/255,blue:30/255)
 static func f2()->pM8 {
   guard let b=UserDefaults(suiteName:group)?.data(forKey:"pM8"),let d=try? JSONDecoder().decode(pM8.self,from:b) else {return pM8()};return d
 }
}

struct bT5: ViewModifier {
 func body(content:Content)->some View {content.padding(20).background(vP6.panel,in:RoundedRectangle(cornerRadius:24))}
}
extension View {
 func v4()->some View {modifier(bT5())}
}

struct wH8:View {
 let c:cJ7;let p:pM8;let f:WidgetFamily;let d:Date
 var body:some View {
   Group {
     if f == .accessoryCircular {
       Gauge(value:Double(p.completed.count),in:0...12){Image(systemName:"book.closed") }currentValueLabel:{Text("\(p.completed.count)")}.gaugeStyle(.accessoryCircular)
     }else if f == .accessoryInline {
       Label(c.w("ready"),systemImage:"book.closed")
     }else if f == .accessoryRectangular {
       VStack(alignment:.leading,spacing:4){Label(c.w("ready"),systemImage:"book.closed.fill").font(.headline);Text(c.n4(d).title).font(.caption).lineLimit(2)}
     }else {
       VStack(alignment:.leading,spacing:f == .systemLarge ? 15:10) {
         HStack {Image(systemName:"book.pages.fill").foregroundStyle(vP6.lime);Text("Stakurim").font(.caption.weight(.semibold));Spacer(minLength:0)}
         if f == .systemSmall {
           Text(c.w("today")).font(.system(size:9,weight:.bold)).foregroundStyle(vP6.lime)
           Text(c.n4(d).title).font(.system(.headline,design:.rounded)).lineLimit(3).minimumScaleFactor(0.8)
           Spacer(minLength:0);HStack {Text("\(p.completed.count)/12").font(.caption.monospacedDigit()).foregroundStyle(.secondary);Spacer();Image(systemName:"arrow.up.right").foregroundStyle(vP6.lime)}
         }else {
           HStack(alignment:.firstTextBaseline){Text("\(p.completed.count) / 12").font(.system(.title,design:.rounded,weight:.bold));Spacer();Label("\(p.j4(d)) \(c.w("days"))",systemImage:"flame.fill").font(.caption).foregroundStyle(vP6.lime)}
           ProgressView(value:Double(p.completed.count),total:12).tint(vP6.lime)
           if f == .systemMedium {Text(c.w("progress")).font(.caption).foregroundStyle(.secondary)}
           if f == .systemLarge {
             Text(c.w("courseMap")).font(.caption.weight(.bold)).foregroundStyle(vP6.lime)
             ForEach(0..<3){k in
               HStack {Text(c.w("level\(k+1)")).font(.caption);Spacer();Text("\(p.completed.filter{$0/4==k}.count)/4").font(.caption.monospacedDigit()).foregroundStyle(vP6.lime)}
             }
             Divider().overlay(.white.opacity(0.2))
             HStack{Label(c.w("quizLabel"),systemImage:"checkmark.circle");Spacer();Text("\(p.completed.count)/12")}.font(.caption)
             HStack{Label(c.w("certificate"),systemImage:p.passed==nil ? "lock":"seal.fill");Spacer();Image(systemName:p.passed==nil ? "circle":"checkmark.circle.fill").foregroundStyle(vP6.lime)}.font(.caption)
           }
         }
       }.foregroundStyle(.white)
     }
   }
 }
}
