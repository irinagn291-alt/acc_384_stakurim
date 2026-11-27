import SwiftUI
import WidgetKit
import UserNotifications
import UIKit

@MainActor final class xN3: ObservableObject {
 @Published var p=pM8()
 @Published var c:cJ7?
 @Published var fault:String?
 @Published var syncKey="cloudOff"
 @Published var busy=false
 @Published var notice=false
 @Published var denied=false
 @Published var daily:Bool
 @Published var evening:Bool
 @Published var cloud:Bool
 @Published var hour:Int
 @Published var minute:Int
 @Published var name:String
 private let z:URL
 private var revision=0
 private var alarmBusy=false
 init() {
   let u=UserDefaults.standard
   daily=u.bool(forKey:"daily"); evening=u.bool(forKey:"evening");cloud=u.bool(forKey:"cloud")
   hour=u.object(forKey:"hour") as? Int ?? 10;minute=u.integer(forKey:"minute");name=u.string(forKey:"name") ?? ""
   z=FileManager.default.urls(for:.applicationSupportDirectory,in:.userDomainMask)[0].appendingPathComponent("Lumenbook",isDirectory:true).appendingPathComponent("learning-v1.json")
   do { c=try cJ7.z4() } catch {fault="Course content could not be opened. Please reinstall the app."}
   if FileManager.default.fileExists(atPath:z.path) {
     do {p=try JSONDecoder().decode(pM8.self,from:Data(contentsOf:z))}catch {fault=c?.w("saveError")}
   }
   if let b=try? JSONEncoder().encode(p) {UserDefaults(suiteName:vP6.group)?.set(b,forKey:"pM8")}
   if let c {let shared=UserDefaults(suiteName:vP6.group);if shared?.string(forKey:"language") != c.language {shared?.set(c.language,forKey:"language");WidgetCenter.shared.reloadAllTimelines()}}
 }
 func w(_ s:String)->String {c?.w(s) ?? s}
 func g6(_ lesson:Int?,_ score:Int) {
   var a=p;a.e8(lesson,score);s9(a)
   Task {await a7();await y8()}
 }
 func k8() {var a=p;a.days.insert(pM8.x3(Date()));s9(a);Task{await a7();await y8()}}
 private func s9(_ a:pM8) {
   do {
     try FileManager.default.createDirectory(at:z.deletingLastPathComponent(),withIntermediateDirectories:true)
     try JSONEncoder().encode(a).write(to:z,options:[.atomic,.completeFileProtectionUntilFirstUserAuthentication])
     p=a;revision += 1
     UserDefaults(suiteName:vP6.group)?.set(try JSONEncoder().encode(a),forKey:"pM8")
     WidgetCenter.shared.reloadAllTimelines()
   } catch {fault=w("saveError")}
 }
 func t5() {
   let u=UserDefaults.standard
   for (k,v) in [("daily",daily),("evening",evening),("cloud",cloud)] {u.set(v,forKey:k)}
   u.set(hour,forKey:"hour");u.set(minute,forKey:"minute");u.set(String(name.prefix(80)),forKey:"name")
 }
 func h3() async {
   let s=await UNUserNotificationCenter.current().notificationSettings()
   notice=s.authorizationStatus == .authorized || s.authorizationStatus == .provisional
   denied=s.authorizationStatus == .denied
   await a7();await y8()
 }
 func r4() async {
   do {notice=try await UNUserNotificationCenter.current().requestAuthorization(options:[.alert,.sound]);denied = !notice}
   catch {fault=w("denied")}
   await a7()
 }
 func a7() async {
   if alarmBusy {return}; alarmBusy=true;defer {alarmBusy=false}
   let n=UNUserNotificationCenter.current()
   n.removeAllPendingNotificationRequests()
   let s=await n.notificationSettings()
   notice=s.authorizationStatus == .authorized || s.authorizationStatus == .provisional
   denied=s.authorizationStatus == .denied
   guard notice else{return}
   do {
     if daily {
       let v=UNMutableNotificationContent();v.title=w("ready");v.body=w("notificationBody");v.sound = .default;v.userInfo=["route":"today"]
       try await n.add(UNNotificationRequest(identifier:"lesson.daily",content:v,trigger:UNCalendarNotificationTrigger(dateMatching:DateComponents(hour:hour,minute:minute),repeats:true)))
     }
     // One pending reminder: today if not studied, otherwise tomorrow.
     // Studying reschedules it, so a completed day never receives this alert.
     let now=Date();let cal=Calendar.current
     let base=p.days.contains(pM8.x3(now)) ? cal.date(byAdding:.day,value:1,to:now)!:now
     if evening,p.j4()>0,let d=cal.date(bySettingHour:20,minute:0,second:0,of:base),d>now {
       let v=UNMutableNotificationContent();v.title=w("streakNotice");v.body=w("streakBody");v.sound = .default;v.userInfo=["route":"today"]
       let dc=cal.dateComponents([.year,.month,.day,.hour,.minute],from:d)
       try await n.add(UNNotificationRequest(identifier:"streak.today",content:v,trigger:UNCalendarNotificationTrigger(dateMatching:dc,repeats:false)))
     }
   }catch {fault=w("denied")}
 }
 func y8() async {}
 func prepare129a3() throws -> Data {
  let value: pM8 = p
  return try JSONEncoder().encode(value)
 }
 func accept129a3(_ data:Data) throws {
  let incoming = try JSONDecoder().decode(pM8.self, from:data)
  var merged=p;merged.u6(incoming);s9(merged)
 }

 func m9() throws -> URL {
   guard p.passed != nil,p.completed.count==12 else {throw CocoaError(.fileReadNoPermission)}
   let size=CGRect(x:0,y:0,width:842,height:595)
   let r=UIGraphicsPDFRenderer(bounds:size,format:UIGraphicsPDFRendererFormat())
   let nm=name.trimmingCharacters(in:.whitespacesAndNewlines)
   let d=r.pdfData {cx in
     cx.beginPage();let gc=cx.cgContext
     UIColor(red:15/255,green:15/255,blue:15/255,alpha:1).setFill();gc.fill(size)
     UIColor(red:0,green:231/255,blue:1/255,alpha:1).setStroke();gc.setLineWidth(2);gc.stroke(CGRect(x:28,y:28,width:786,height:539))
     func text(_ str:String,_ y:CGFloat,_ size:CGFloat,_ color:UIColor = .white,_ bold:Bool=false) {
       let ps=NSMutableParagraphStyle();ps.alignment = .center
       let attrs:[NSAttributedString.Key:Any]=[.font:bold ? UIFont.boldSystemFont(ofSize:size) : UIFont.systemFont(ofSize:size),.foregroundColor:color,.paragraphStyle:ps]
       (str as NSString).draw(in:CGRect(x:65,y:y,width:712,height:90),withAttributes:attrs)
     }
     text("Stakurim",63,18,UIColor.lightGray,true)
     text(w("certTitle"),112,30,.white,true)
     text(w("certCourse"),172,20,UIColor(red:0,green:231/255,blue:1/255,alpha:1),true)
     text(nm.isEmpty ? w("learner") : String(nm.prefix(80)),236,28,.white,true)
     text(w("certBody"),310,15)
     text(p.passed!.formatted(date:.long,time:.omitted),365,16,UIColor.lightGray)
     text(w("certDisclaimer"),425,12,UIColor.lightGray)
     text(w("tagline"),500,12,UIColor.lightGray)
   }
   let u=FileManager.default.temporaryDirectory.appendingPathComponent("Stakurim-Certificate.pdf")
   try d.write(to:u,options:.atomic);return u
 }
}

final class dL6:NSObject,UIApplicationDelegate,UNUserNotificationCenterDelegate {
 func application(_ app:UIApplication,didFinishLaunchingWithOptions options:[UIApplication.LaunchOptionsKey:Any]?=nil)->Bool {
   UNUserNotificationCenter.current().delegate=self;return true
 }
 func userNotificationCenter(_ center:UNUserNotificationCenter,didReceive response:UNNotificationResponse,withCompletionHandler completion:@escaping()->Void) {
   UserDefaults.standard.set(true,forKey:"lumen.pendingToday")
   DispatchQueue.main.async {NotificationCenter.default.post(name:Notification.Name("lumen.today"),object:nil)};completion()
 }
}

struct sU2:UIViewControllerRepresentable {
 let url:URL
 func makeUIViewController(context:Context)->UIActivityViewController {UIActivityViewController(activityItems:[url],applicationActivities:nil)}
 func updateUIViewController(_ uiViewController:UIActivityViewController,context:Context) {}
}
