import SwiftUI
import WidgetKit

@main struct rH4: App {
  @UIApplicationDelegateAdaptor(dL6.self) var dl
  @StateObject private var n = xN3()
  var body: some Scene {
    WindowGroup {
      LaunchContent {
        jB8().environmentObject(n).preferredColorScheme(.dark)
      }
    }
  }
}

struct aQ3:Identifiable {let id=UUID();let lesson:Int?;let questions:[qV4]}
struct jB8:View {
 @EnvironmentObject var n:xN3
 @Environment(\.scenePhase) var phase
 @State private var tab=0
 @State private var path:[Int]=[]
 @State private var quiz:aQ3?
 @State private var debugFamily:WidgetFamily?
 var body:some View {
   Group {if let c=n.c {
     TabView(selection:$tab) {
       NavigationStack(path:$path) {
         eD5(c:c,onLesson:{path.append($0)},onExam:{quiz=aQ3(lesson:nil,questions:c.lessons.compactMap{$0.questions.randomElement()}.shuffled())})
           .navigationDestination(for:Int.self) {id in
             if let l=c.lessons.first(where:{$0.id==id}) {fW7(l:l,onQuiz:{quiz=aQ3(lesson:id,questions:l.questions.shuffled())})}
           }
       }.tabItem{Label(n.w("course"),systemImage:"square.grid.2x2.fill")}.tag(0)
       NavigationStack{mG4(c:c)}.tabItem{Label(n.w("glossary"),systemImage:"text.book.closed.fill")}.tag(1)
       NavigationStack{hZ6(onExam:{quiz=aQ3(lesson:nil,questions:c.lessons.compactMap{$0.questions.randomElement()}.shuffled())})}.tabItem{Label(n.w("certificate"),systemImage:"seal.fill")}.tag(2)
       NavigationStack{uK9()}.tabItem{Label(n.w("settings"),systemImage:"slider.horizontal.3")}.tag(3)
     }
     .tint(vP6.lime)
     .sheet(item:$quiz){vC8(a:$0).environmentObject(n).interactiveDismissDisabled()}
     .onNativeURL{url in open(url,c)}
     .onReceive(NotificationCenter.default.publisher(for:Notification.Name("lumen.today"))){_ in UserDefaults.standard.removeObject(forKey:"lumen.pendingToday");tab=0;path=[c.n4().id]}
     #if DEBUG
     .sheet(item:Binding<zG1?>(get:{debugFamily.map{zG1(f:$0)}},set:{debugFamily=$0?.f})) {q in
       VStack {wH8(c:c,p:n.p,f:q.f,d:Date()).frame(width:q.f == .systemSmall ? 160:340,height:q.f == .systemLarge ? 350: q.f == .accessoryRectangular ? 90:160).padding(20);Text("WidgetKit renderer · local state").font(.caption)}.background(vP6.ink)
     }
     #endif
   } else {ContentUnavailableView("Stakurim",systemImage:"book.closed",description:Text(n.fault ?? ""))}}
   .background(vP6.ink)
   .task{
     if UserDefaults.standard.bool(forKey:"lumen.pendingToday"),let c=n.c {UserDefaults.standard.removeObject(forKey:"lumen.pendingToday");tab=0;path=[c.n4().id]}
     #if DEBUG
     if let i=ProcessInfo.processInfo.arguments.firstIndex(of:"--qa-route"),ProcessInfo.processInfo.arguments.count>i+1,let u=URL(string:ProcessInfo.processInfo.arguments[i+1]),let c=n.c {open(u,c)}
     #endif
     await n.h3()
   }
   .onChange(of:phase){_,p in if p == .active {Task{await n.h3()}}}
   .onReceive(NotificationCenter.default.publisher(for:UIApplication.significantTimeChangeNotification)){_ in n.objectWillChange.send();WidgetCenter.shared.reloadAllTimelines();Task{await n.h3()}}
   .alert(n.w("error"),isPresented:Binding(get:{n.fault != nil},set:{if !$0{n.fault=nil}})){Button("OK"){n.fault=nil}} message:{Text(n.fault ?? "")}
 }
 private func open(_ u:URL,_ c:cJ7) {
   guard u.scheme=="learn2earn" else{return}
   switch u.host {
   case "lesson":if let s=u.pathComponents.last,let id=Int(s),c.lessons.contains(where:{$0.id==id}) {tab=0;path=[id]}
   case "today":tab=0;path=[c.n4().id]
   case "certificate":tab=2
   case "course":tab=0;path=[]
   #if DEBUG
   case "qa": switch u.lastPathComponent {case "small":debugFamily = .systemSmall;case "medium":debugFamily = .systemMedium;case "large":debugFamily = .systemLarge;default:debugFamily = .accessoryRectangular}
   #endif
   default:break
   }
 }
}
struct zG1:Identifiable {var f:WidgetFamily;var id:String{"\(f)"}}

struct eD5:View {
 @EnvironmentObject var n:xN3
 @Environment(\.horizontalSizeClass) var width
 let c:cJ7;let onLesson:(Int)->Void;let onExam:()->Void
 var body:some View {
   ScrollView {
     VStack(alignment:.leading,spacing:24) {
       HStack {Label("Stakurim",systemImage:"book.pages.fill").font(.headline);Spacer();Image(systemName:"checkmark.shield.fill").foregroundStyle(vP6.lime).accessibilityHidden(true)}
       VStack(alignment:.leading,spacing:16) {
         Text(c.w("tagline")).font(.caption.weight(.semibold)).foregroundStyle(vP6.lime)
         Text(c.w("hero")).font(.system(size:width == .regular ? 42:32,weight:.bold,design:.rounded)).fixedSize(horizontal:false,vertical:true)
         HStack(alignment:.center,spacing:18) {
           iY5(kind:"network",c:c).frame(maxWidth:180).frame(height:100).accessibilityHidden(true)
           VStack(alignment:.leading,spacing:9) {Text(c.w("offline")).font(.subheadline).foregroundStyle(.secondary);Text(c.w("notAccredited")).font(.caption).foregroundStyle(.secondary)}
         }
       }
       HStack(alignment:.top,spacing:12) {
         VStack(alignment:.leading,spacing:9) {Text(c.w("progress")).font(.caption).foregroundStyle(.secondary);Text("\(n.p.completed.count) / 12").font(.system(.title,design:.rounded,weight:.bold)).monospacedDigit();ProgressView(value:Double(n.p.completed.count),total:12).tint(vP6.lime)}.frame(maxWidth:.infinity,alignment:.leading)
         Rectangle().fill(.white.opacity(0.12)).frame(width:1,height:62)
         VStack(alignment:.leading,spacing:9) {Text(c.w("streak")).font(.caption).foregroundStyle(.secondary);Label("\(n.p.j4()) \(c.w("days"))",systemImage:"flame.fill").font(.system(.title3,design:.rounded,weight:.bold)).foregroundStyle(vP6.lime);Text("\(n.p.days.count) · \(c.w("complete"))").font(.caption2).foregroundStyle(.secondary)}.frame(maxWidth:.infinity,alignment:.leading)
       }.v4().accessibilityElement(children:.combine).accessibilityIdentifier("course-progress")
       Button {onLesson(c.n4().id)} label: {
         HStack(spacing:16) {Image(systemName:"sparkle").font(.title2);VStack(alignment:.leading,spacing:7) {Text(c.w("today")).font(.caption2.weight(.heavy)).tracking(1.8);Text(c.n4().title).font(.title3.weight(.semibold))};Spacer();Image(systemName:"arrow.up.right")}.foregroundStyle(vP6.ink).padding(22).background(vP6.lime,in:RoundedRectangle(cornerRadius:24))
       }.buttonStyle(.plain).accessibilityIdentifier("today-lesson")
       let columns=[GridItem(.flexible(),spacing:14)] + (width == .regular ? [GridItem(.flexible(),spacing:14)]:[])
       ForEach(0..<3,id:\.self){level in
         VStack(alignment:.leading,spacing:14) {
           Text(c.w("level\(level+1)")).font(.headline).foregroundStyle(.secondary)
           LazyVGrid(columns:columns,spacing:12) {ForEach(c.lessons.filter{$0.level==level}){l in
             Button{onLesson(l.id)} label: {
               HStack(spacing:15) {
                 Text(String(format:"%02d",l.id+1)).font(.system(.title2,design:.monospaced,weight:.medium)).foregroundStyle(vP6.lime).frame(width:34)
                 VStack(alignment:.leading,spacing:7) {Text(l.title).font(.headline).foregroundStyle(.white).multilineTextAlignment(.leading);Text("4 \(c.w("minute"))").font(.caption).foregroundStyle(.secondary)}
                 Spacer(minLength:3);Image(systemName:n.p.completed.contains(l.id) ? "checkmark.circle.fill":"arrow.right").foregroundStyle(n.p.completed.contains(l.id) ? vP6.lime:.secondary)
               }.padding(18).frame(maxWidth:.infinity,minHeight:92,alignment:.leading).background(vP6.panel,in:RoundedRectangle(cornerRadius:20))
             }.buttonStyle(.plain).accessibilityIdentifier("lesson-\(l.id)")
           }}
         }
       }
       VStack(alignment:.leading,spacing:14) {
         HStack {Image(systemName:"graduationcap.fill").foregroundStyle(vP6.lime);Text(c.w("exam")).font(.title2.bold())}
         Text(c.w("examDesc")).font(.subheadline).foregroundStyle(.secondary)
         Button(action:onExam){Label(c.w(n.p.completed.count==12 ? "beginExam":"locked"),systemImage:n.p.completed.count==12 ? "arrow.right":"lock.fill").frame(maxWidth:.infinity).padding(.vertical,8)}.buttonStyle(.borderedProminent).tint(vP6.lime).foregroundStyle(.black).disabled(n.p.completed.count<12).accessibilityIdentifier("begin-exam")
       }.v4()
     }.padding(20).frame(maxWidth:1100)
   }.background(vP6.ink).toolbar(.hidden,for:.navigationBar)
 }
}

struct fW7:View {
 @EnvironmentObject var n:xN3
 @Environment(\.horizontalSizeClass) var width
 @Environment(\.dynamicTypeSize) var typeSize
 let l:kR9;let onQuiz:()->Void
 @State private var reviewed=false
 var body:some View {
   ScrollView {VStack(alignment:.leading,spacing:26) {
     Text(n.w("level\(l.level+1)")).font(.caption.weight(.semibold)).foregroundStyle(vP6.lime)
     Text(l.title).font(.system(.largeTitle,design:.rounded,weight:.bold)).accessibilityIdentifier("lesson-title")
     if width == .regular && !typeSize.isAccessibilitySize {
       HStack(alignment:.top,spacing:28) {reading.frame(maxWidth:.infinity);visual.frame(width:300)}
     }else {VStack(alignment:.leading,spacing:24) {visual;reading}}
     VStack(alignment:.leading,spacing:12) {Label(n.w("takeaway"),systemImage:"lightbulb.fill").font(.headline).foregroundStyle(vP6.lime);Text(l.takeaway).font(.title3.weight(.medium)).fixedSize(horizontal:false,vertical:true)}.frame(maxWidth:.infinity,alignment:.leading).v4()
     Button(action:onQuiz){Label(n.w("check"),systemImage:"checkmark.circle").frame(maxWidth:.infinity).padding(12)}.buttonStyle(.borderedProminent).tint(vP6.lime).foregroundStyle(.black).accessibilityIdentifier("lesson-check")
     if n.p.completed.contains(l.id) {
       Button {n.k8();reviewed=true}label:{Label(n.w(reviewed ? "reviewed":"recordReview"),systemImage:"arrow.clockwise").frame(maxWidth:.infinity).padding(8)}.buttonStyle(.bordered).tint(vP6.lime).disabled(reviewed).accessibilityIdentifier("record-review")
     }
   }.padding(22).frame(maxWidth:1100)}.background(vP6.ink).navigationTitle(String(format:"%02d / 12",l.id+1)).navigationBarTitleDisplayMode(.inline)
 }
 private var reading:some View {VStack(alignment:.leading,spacing:24){ForEach(Array(l.paragraphs.enumerated()),id:\.offset){i,s in Text(s).font(.body).lineSpacing(7).fixedSize(horizontal:false,vertical:true)}}}
 private var visual:some View {VStack(alignment:.leading,spacing:18){Text(n.w("diagram")).font(.caption.weight(.medium)).foregroundStyle(.secondary);if let c=n.c {iY5(kind:l.diagram,c:c).frame(minHeight:150)}}.frame(maxWidth:.infinity).v4()}
}

struct iY5:View {
 let kind:String;let c:cJ7
 var body:some View {
   VStack(spacing:14) {
     if kind=="keys" {
       HStack(spacing:14){node("key.fill",c.w("private"));Image(systemName:"arrow.right").foregroundStyle(Color.white.opacity(0.65));node("signature",c.w("public"))}
     }else if kind=="shield" {
       HStack(spacing:12){node("pause.circle",c.w("pause"));node("doc.text.magnifyingglass",c.w("read"));node("checkmark.shield",c.w("verify"))}
     }else {
       HStack(spacing:8){ForEach(0..<3){i in
         VStack(spacing:8){Image(systemName:kind=="network" ? "desktopcomputer":"square.stack.3d.up.fill").font(.system(size:25));Text(kind=="hash" ? ["#A7","#B2","#C9"][i]:String(format:"%02d",i+1)).font(.caption.monospaced())}.frame(maxWidth:.infinity).padding(.vertical,15).background(vP6.lime.opacity(0.09),in:RoundedRectangle(cornerRadius:16)).overlay(RoundedRectangle(cornerRadius:16).stroke(vP6.lime.opacity(0.4)))
         if i<2 {Image(systemName:"link").font(.caption).foregroundStyle(vP6.lime)}
       }}
       Text(c.w(kind=="network" ? "network":kind=="hash" ? "hash":"records")).font(.caption).foregroundStyle(Color.white.opacity(0.65))
     }
   }.foregroundStyle(vP6.lime).accessibilityElement(children:.combine)
 }
 private func node(_ s:String,_ t:String)->some View {VStack(spacing:12){Image(systemName:s).font(.system(size:30));Text(t).font(.caption).foregroundStyle(.white).multilineTextAlignment(.center)}.frame(maxWidth:.infinity).padding(.vertical,18).background(vP6.lime.opacity(0.08),in:RoundedRectangle(cornerRadius:15))}
}

struct vC8:View {
 @EnvironmentObject var n:xN3
 @Environment(\.dismiss) var dismiss
 let a:aQ3
 @State private var idx=0
 @State private var choice:Int?
 @State private var checked=false
 @State private var score=0
 @State private var ended=false
 @State private var leave=false
 private var q:qV4 {a.questions[idx]}
 private var pass:Bool {score >= (a.lesson==nil ? 10:2)}
 var body:some View {
   NavigationStack {
     ScrollView {VStack(alignment:.leading,spacing:24) {
       if ended {
         Image(systemName:pass ? "checkmark.seal.fill":"book.fill").font(.system(size:60)).foregroundStyle(vP6.lime)
         Text(n.w(pass ? "passed":"retryTitle")).font(.largeTitle.bold()).accessibilityIdentifier("quiz-result")
         Text("\(score) / \(a.questions.count)").font(.system(size:50,weight:.bold,design:.rounded)).foregroundStyle(vP6.lime)
         Text(n.w(a.lesson==nil ? (pass ? "examPass":"examFail"):(pass ? "lessonPass":"lessonFail"))).font(.title3).foregroundStyle(.secondary)
         Button(n.w("done")){dismiss()}.buttonStyle(.borderedProminent).tint(vP6.lime).foregroundStyle(.black).accessibilityIdentifier("quiz-done")
         if !pass {Button(n.w("retry")){idx=0;choice=nil;checked=false;score=0;ended=false}.buttonStyle(.bordered).tint(vP6.lime).accessibilityIdentifier("quiz-retry")}
       }else {
         Text("\(n.w("question")) \(idx+1) / \(a.questions.count)").font(.caption.weight(.semibold)).foregroundStyle(vP6.lime)
         ProgressView(value:Double(idx),total:Double(a.questions.count)).tint(vP6.lime)
         Text(q.prompt).font(.system(.title2,design:.rounded,weight:.bold)).fixedSize(horizontal:false,vertical:true).accessibilityIdentifier("quiz-prompt")
         ForEach(q.options.indices,id:\.self){i in
           Button{choice=i} label:{HStack(alignment:.top,spacing:14){Image(systemName:checked && i==q.answer ? "checkmark.circle.fill":choice==i ? "largecircle.fill.circle":"circle");Text(q.options[i]).frame(maxWidth:.infinity,alignment:.leading);if checked && choice==i && i != q.answer {Image(systemName:"xmark.circle")}}.font(.body.weight(.medium)).foregroundStyle(checked && i==q.answer ? vP6.lime:.white).padding(20).background(choice==i ? vP6.lime.opacity(0.12):vP6.panel,in:RoundedRectangle(cornerRadius:18)).overlay(RoundedRectangle(cornerRadius:18).stroke(choice==i ? vP6.lime:.clear,lineWidth:1.5))}.buttonStyle(.plain).disabled(checked).accessibilityIdentifier("answer-\(i)")
         }
         if checked {VStack(alignment:.leading,spacing:10){Label(n.w(choice==q.answer ? "correct":"incorrect"),systemImage:choice==q.answer ? "checkmark.circle":"arrow.counterclockwise").font(.headline).foregroundStyle(vP6.lime);Text(q.explanation).font(.body).lineSpacing(4)}.v4().accessibilityIdentifier("answer-explanation")}
         Button(n.w(checked ? (idx==a.questions.count-1 ? "finish":"next"):"submit")) {
           if checked {
             if idx==a.questions.count-1 {n.g6(a.lesson,score);ended=true}
             else {idx += 1;choice=nil;checked=false}
           }else {if choice==q.answer{score += 1};checked=true}
         }.buttonStyle(.borderedProminent).tint(vP6.lime).foregroundStyle(.black).disabled(choice==nil).controlSize(.large).accessibilityIdentifier("quiz-action")
       }
     }.padding(24).frame(maxWidth:720,alignment:.leading).frame(maxWidth:.infinity)}.background(vP6.ink).navigationTitle(n.w(a.lesson==nil ? "exam":"quiz")).navigationBarTitleDisplayMode(.inline)
     .toolbar{ToolbarItem(placement:.cancellationAction){Button{if ended{dismiss()}else{leave=true}}label:{Image(systemName:"xmark")}.accessibilityLabel(n.w("leave"))}}
     .confirmationDialog(n.w("exitQuiz"),isPresented:$leave,titleVisibility:.visible){Button(n.w("leave"),role:.destructive){dismiss()};Button(n.w("cancel"),role:.cancel){}} message:{Text(n.w("exitBody"))}
   }.tint(vP6.lime)
 }
}

struct mG4:View {
 @EnvironmentObject var n:xN3
 let c:cJ7
 @State private var query=""
 private var terms:[tF2] {c.terms.filter{query.isEmpty || $0.title.localizedStandardContains(query) || $0.definition.localizedStandardContains(query)}.sorted{$0.title.localizedStandardCompare($1.title) == .orderedAscending}}
 var body:some View {
   ScrollView {LazyVStack(alignment:.leading,spacing:12) {
     if terms.isEmpty {ContentUnavailableView(c.w("noResults"),systemImage:"magnifyingglass",description:Text(c.w("searchHint"))).accessibilityIdentifier("glossary-empty")}
     ForEach(terms){t in VStack(alignment:.leading,spacing:12){Text(t.title).font(.title3.bold()).foregroundStyle(vP6.lime);Text(t.definition).font(.body).lineSpacing(4)}.frame(maxWidth:.infinity,alignment:.leading).v4().accessibilityIdentifier("term-\(t.id)")}
   }.padding(20).frame(maxWidth:900).frame(maxWidth:.infinity)}.background(vP6.ink).navigationTitle(n.w("glossary")).searchable(text:$query,placement:.navigationBarDrawer(displayMode:.always),prompt:n.w("search"))
 }
}

struct hZ6:View {
 @EnvironmentObject var n:xN3
 let onExam:()->Void
 @State private var url:URL?
 @State private var share=false
 var body:some View {
   ScrollView {VStack(alignment:.leading,spacing:24) {
     Image(systemName:n.p.passed==nil ? "graduationcap":"seal.fill").font(.system(size:64)).foregroundStyle(vP6.lime)
     Text(n.w(n.p.passed==nil ? "certLocked":"certReady")).font(.system(.largeTitle,design:.rounded,weight:.bold))
     if let date=n.p.passed {
       VStack(spacing:16) {
         Text("Stakurim").font(.caption.weight(.bold)).tracking(3).foregroundStyle(vP6.lime)
         Text(n.w("certTitle")).font(.title.bold()).multilineTextAlignment(.center)
         Divider().overlay(vP6.lime)
         Text(n.w("certCourse")).font(.title3.bold()).multilineTextAlignment(.center)
         Text(n.name.trimmingCharacters(in:.whitespacesAndNewlines).isEmpty ? n.w("learner"):n.name).font(.title2).multilineTextAlignment(.center)
         Text(n.w("certBody")).multilineTextAlignment(.center)
         Text(date.formatted(date:.long,time:.omitted)).foregroundStyle(.secondary)
         Text(n.w("certDisclaimer")).font(.caption).foregroundStyle(.secondary).multilineTextAlignment(.center)
       }.frame(maxWidth:.infinity).v4().overlay(RoundedRectangle(cornerRadius:24).stroke(vP6.lime.opacity(0.5))).accessibilityElement(children:.contain).accessibilityIdentifier("certificate-earned")
       TextField(n.w("certName"),text:$n.name).textContentType(.name).submitLabel(.done).padding(18).background(vP6.panel,in:RoundedRectangle(cornerRadius:14)).accessibilityIdentifier("certificate-name").onChange(of:n.name){_,v in n.name=String(v.prefix(80));n.t5()}
       Button{do{url=try n.m9();share=true}catch{n.fault=n.w("pdfError")}}label:{Label(n.w("sharePDF"),systemImage:"square.and.arrow.up").frame(maxWidth:.infinity).padding(10)}.buttonStyle(.borderedProminent).tint(vP6.lime).foregroundStyle(.black).accessibilityIdentifier("certificate-share")
     }else {
       Text(n.w("examDesc")).font(.title3).foregroundStyle(.secondary)
       ProgressView(value:Double(n.p.completed.count),total:12).tint(vP6.lime)
       Text("\(n.p.completed.count) / 12 · \(n.w("complete"))").foregroundStyle(vP6.lime)
       Button(n.w(n.p.completed.count<12 ? "locked":"beginExam"),action:onExam).buttonStyle(.borderedProminent).tint(vP6.lime).foregroundStyle(.black).disabled(n.p.completed.count<12).accessibilityIdentifier("certificate-exam")
     }
   }.padding(24).frame(maxWidth:800,alignment:.leading).frame(maxWidth:.infinity)}.background(vP6.ink).navigationTitle(n.w("certificate"))
   .sheet(isPresented:$share){if let url {sU2(url:url)}}
 }
}

struct uK9:View {
 @EnvironmentObject var n:xN3
 var body:some View {
   Form {
     Section {
       Text(n.w("reminderExplain")).foregroundStyle(.secondary)
       Toggle(n.w("daily"),isOn:$n.daily).accessibilityIdentifier("daily-toggle")
       if n.daily {DatePicker(n.w("time"),selection:Binding(get:{Calendar.current.date(from:DateComponents(hour:n.hour,minute:n.minute)) ?? Date()},set:{let c=Calendar.current.dateComponents([.hour,.minute],from:$0);n.hour=c.hour ?? 10;n.minute=c.minute ?? 0;n.t5();Task{await n.a7()}}),displayedComponents:.hourAndMinute)}
       Toggle(n.w("evening"),isOn:$n.evening)
       if !n.notice && !n.denied {Button(n.w("allow")){Task{await n.r4()}}.accessibilityIdentifier("enable-reminders")}
       if n.denied {Text(n.w("denied")).font(.caption);Button(n.w("openSettings")){if let u=URL(string:UIApplication.openSettingsURLString){UIApplication.shared.open(u)}}}
     } header:{Text(n.w("reminders"))}
   F129a3(encode: n.prepare129a3, apply: n.accept129a3)
     Section {Text(n.w("privacyBody")).font(.subheadline);Text(n.w("language")).font(.caption).foregroundStyle(.secondary)}header:{Text(n.w("privacy"))}
     Section {Text(n.w("tagline")).foregroundStyle(vP6.lime);Text("Stakurim · 1.3.1 (1137)").font(.caption).foregroundStyle(.secondary)}
   }.scrollContentBackground(.hidden).background(vP6.ink).navigationTitle(n.w("settings")).tint(vP6.lime)
   .onChange(of:n.daily){_,_ in n.t5();Task{await n.a7()}}
   .onChange(of:n.evening){_,_ in n.t5();Task{await n.a7()}}
   .onChange(of:n.cloud){_,_ in n.t5();Task{await n.y8()}}
 }
}

import UniformTypeIdentifiers

private struct F129a3:View {
 let encode:() throws -> Data
 let apply:(Data) throws -> Void
 @Environment(\.locale) private var language
 @State private var exporting=false
 @State private var importing=false
 @State private var document:Envelope?
 @State private var status=""
 private var labels:[String] {
  let words:[String:[String]]=["en":["Export file","Import file","File imported"],"de":["Datei exportieren","Datei importieren","Datei importiert"],"fr":["Exporter un fichier","Importer un fichier","Fichier importé"],"pt":["Exportar arquivo","Importar arquivo","Arquivo importado"]]
  return words[language.language.languageCode?.identifier ?? "en"] ?? words["en"]!
 }
 private struct Envelope:FileDocument {
  static var readableContentTypes:[UTType]{[.json]}
  let contents:Data
  init(contents:Data){self.contents=contents}
  init(configuration:ReadConfiguration)throws{guard let data=configuration.file.regularFileContents else{throw CocoaError(.fileReadCorruptFile)};contents=data}
  func fileWrapper(configuration:WriteConfiguration)throws->FileWrapper{FileWrapper(regularFileWithContents:contents)}
 }
 var body:some View {
  VStack(alignment:.leading,spacing:12){
   Button {do {let payload=try encode();let obj=try JSONSerialization.jsonObject(with:payload,options:[.fragmentsAllowed])
    document=Envelope(contents:try JSONSerialization.data(withJSONObject:["format":"com.learn2earn.app-def6ac29c514/1","payload":obj]));status="";exporting=true
   }catch{status=error.localizedDescription}} label:{Label(labels[0],systemImage:"square.and.arrow.up")}.buttonStyle(.borderless)
   Button {importing=true} label:{Label(labels[1],systemImage:"square.and.arrow.down")}.buttonStyle(.borderless)
   if !status.isEmpty{Text(status).font(.footnote).foregroundStyle(.secondary)}
  }.fileExporter(isPresented:$exporting,document:document,contentType:.json,defaultFilename:"Stakurim - Learning record"){
   if case .failure(let error)=$0{status=error.localizedDescription}
  }.fileImporter(isPresented:$importing,allowedContentTypes:[.json]){
   do {let url=try $0.get();let scoped=url.startAccessingSecurityScopedResource();defer{if scoped{url.stopAccessingSecurityScopedResource()}}
    guard let size=try url.resourceValues(forKeys:[.fileSizeKey]).fileSize,size>0,size<100_000_000 else{throw CocoaError(.fileReadTooLarge)}
    let raw=try JSONSerialization.jsonObject(with:Data(contentsOf:url))
    guard let envelope=raw as? [String:Any],envelope["format"] as? String=="com.learn2earn.app-def6ac29c514/1",let payload=envelope["payload"] else{throw CocoaError(.fileReadCorruptFile)}
    try apply(JSONSerialization.data(withJSONObject:payload,options:[.fragmentsAllowed]));status=labels[2]
   }catch{status=error.localizedDescription}
  }
 }
}
