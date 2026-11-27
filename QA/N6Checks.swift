import XCTest
import Foundation

final class nE7:XCTestCase {
 let app=XCUIApplication()
 override func setUpWithError() throws {continueAfterFailure=false}
 func content(_ lang:String="en") throws->cJ7 {try cJ7.z4(lang,in:Bundle(for:Self.self))}
 func launch(_ route:String?=nil,_ lang:String="en") {
   app.terminate();app.launchArguments=["-AppleLanguages","(\(lang))","-AppleLocale",lang=="pt-BR" ? "pt_BR":lang]
   if let route{app.launchArguments += ["--qa-route",route]};app.launch()
 }
 func tab(_ name:String) {let e=app.buttons[name].firstMatch;XCTAssertTrue(e.waitForExistence(timeout:8));e.coordinate(withNormalizedOffset:CGVector(dx:0.5,dy:0.5)).tap()}
 func shot(_ name:String) {let a=XCTAttachment(screenshot:app.screenshot());a.name=name;a.lifetime = .keepAlways;add(a)}
 func tap(_ e:XCUIElement) {
   XCTAssertTrue(e.waitForExistence(timeout:8))
   for _ in 0..<10 {if e.isHittable {break};app.swipeUp()}
   XCTAssertTrue(e.isHittable);e.tap()
 }
 func solve(_ qs:[qV4],wrong:Bool=false) {
   for i in 0..<qs.count {
     let prompt=app.staticTexts["quiz-prompt"]
     XCTAssertTrue(prompt.waitForExistence(timeout:8));let q=qs.first{$0.prompt==prompt.label}!
     let answer=wrong && i==0 ? (q.answer+1)%3:q.answer
     tap(app.buttons["answer-\(answer)"]);tap(app.buttons["quiz-action"])
     XCTAssertTrue(app.otherElements["answer-explanation"].exists || app.staticTexts[q.explanation].exists)
     if i==0 {shot(wrong ? "quiz-feedback-review":"quiz-feedback-correct")}
     tap(app.buttons["quiz-action"])
   }
   XCTAssertTrue(app.staticTexts["quiz-result"].waitForExistence(timeout:8))
 }
 func test00ContentAndRules() throws {
   let e=try content();let keys=Set(e.ui.keys)
   for lang in ["en","de","fr","pt-BR"] {
     let c=try content(lang);XCTAssertEqual(c.lessons.count,12);XCTAssertEqual(c.terms.count,20);XCTAssertEqual(Set(c.ui.keys),keys)
     XCTAssertFalse(c.ui.values.contains(where:{$0.isEmpty}));XCTAssertEqual(Set(c.lessons.map(\.id)),Set(0..<12))
     for l in c.lessons {XCTAssertEqual(l.questions.count,2);XCTAssertEqual(l.level,l.id/4);XCTAssertEqual(l.paragraphs.count,2)
       for q in l.questions{XCTAssertTrue(q.options.indices.contains(q.answer));XCTAssertEqual(q.options.count,3);XCTAssertFalse(q.explanation.isEmpty)}
     }
   }
   var cal=Calendar(identifier:.gregorian);cal.timeZone=TimeZone(secondsFromGMT:0)!
   let now=cal.date(from:DateComponents(year:2026,month:11,day:15,hour:12))!
   var p=pM8();p.e8(nil,12,at:now);XCTAssertNil(p.passed)
   p.e8(0,1,at:now);XCTAssertTrue(p.completed.isEmpty)
   for id in 0..<12 {p.e8(id,2,at:now)}
   p.e8(nil,9,at:now);XCTAssertNil(p.passed);p.e8(nil,10,at:now);XCTAssertNotNil(p.passed)
   p.days=["2026-11-13","2026-11-14"]
   XCTAssertEqual(p.j4(now,calendar:cal),2);p.days.insert("2026-11-15");XCTAssertEqual(p.j4(now,calendar:cal),3)
   p.days=["2026-11-12"];XCTAssertEqual(p.j4(now,calendar:cal),0)
   var remote=pM8();remote.completed=[3,4];remote.days=["2026-11-14"];remote.scores=["exam":11]
   p.u6(remote);XCTAssertEqual(p.completed.count,12);XCTAssertEqual(p.scores["exam"],12);XCTAssertTrue(p.days.contains("2026-11-14"))
   var reversed=remote;reversed.u6(p);XCTAssertEqual(p,reversed)
 }
 func test10CompleteLearningJourney() throws {
   let c=try content();launch();shot("01-course-first-launch")
   tab(c.w("certificate"));XCTAssertFalse(app.buttons["certificate-exam"].isEnabled);shot("02-certificate-locked")
   for l in c.lessons {
     launch("learn2earn://lesson/\(l.id)")
     XCTAssertTrue(app.staticTexts["lesson-title"].waitForExistence(timeout:8));XCTAssertEqual(app.staticTexts["lesson-title"].label,l.title)
     if l.id==0 {shot("03-offline-lesson")}
     tap(app.buttons["lesson-check"])
     if l.id==0 {solve(l.questions,wrong:true);shot("04-lesson-needs-review");tap(app.buttons["quiz-retry"])}
     solve(l.questions);tap(app.buttons["quiz-done"])
   }
   launch("learn2earn://certificate");XCTAssertTrue(app.buttons["certificate-exam"].isEnabled)
 }
 func test20FinalExamAndCertificate() throws {
   let c=try content();launch("learn2earn://certificate")
   if !app.otherElements["certificate-earned"].exists {
     tap(app.buttons["certificate-exam"])
     let qs=c.lessons.flatMap(\.questions)
     for _ in 0..<12 {
       let prompt=app.staticTexts["quiz-prompt"];XCTAssertTrue(prompt.waitForExistence(timeout:8));let q=qs.first{$0.prompt==prompt.label}!
       tap(app.buttons["answer-\(q.answer)"]);tap(app.buttons["quiz-action"]);tap(app.buttons["quiz-action"])
     }
     shot("05-exam-passed");tap(app.buttons["quiz-done"])
   }
   XCTAssertTrue(app.otherElements["certificate-earned"].exists)
   tap(app.textFields["certificate-name"]);app.textFields["certificate-name"].typeText("Alex Morgan\n")
   shot("06-certificate-earned");tap(app.buttons["certificate-share"]);shot("07-pdf-share-sheet")
   launch("learn2earn://course");XCTAssertTrue(app.staticTexts["12 / 12"].waitForExistence(timeout:8));shot("08-progress-persisted")
 }
 func test30GlossaryCloudAndPermissions() throws {
   let c=try content();launch();tab(c.w("glossary"));shot("09-glossary")
   let s=app.searchFields.firstMatch;tap(s);s.typeText("recovery");XCTAssertTrue(app.staticTexts["Recovery phrase"].waitForExistence(timeout:5));shot("10-glossary-search")
   s.tap();s.buttons["Clear text"].tap();s.typeText("zzzzzz");shot("11-glossary-empty")
   tab(c.w("settings"));shot("12-settings")
   tap(app.switches["cloud-toggle"]);XCTAssertTrue(app.staticTexts[c.w("cloudUnavailable")].waitForExistence(timeout:10));shot("13-icloud-unavailable-offline-safe")
   addUIInterruptionMonitor(withDescription:"Notification permission"){alert in if alert.buttons["Don’t Allow"].exists {alert.buttons["Don’t Allow"].tap();return true};if alert.buttons["Don't Allow"].exists {alert.buttons["Don't Allow"].tap();return true};return false}
   if app.buttons["enable-reminders"].exists {
     tap(app.buttons["enable-reminders"]);app.tap()
     if app.alerts.firstMatch.exists {let a=app.alerts.firstMatch;if a.buttons["Don’t Allow"].exists{a.buttons["Don’t Allow"].tap()}else if a.buttons["Don't Allow"].exists{a.buttons["Don't Allow"].tap()}}
   }
   XCTAssertTrue(app.staticTexts[c.w("denied")].waitForExistence(timeout:8))
   shot("14-notifications-denied")
 }
 func test40Localizations() throws {
   for lang in ["de","fr","pt-BR"] {let c=try content(lang);launch("learn2earn://lesson/8",lang);XCTAssertTrue(app.staticTexts[c.lessons[8].title].waitForExistence(timeout:8));shot("locale-\(lang)-lesson");tab(c.w("glossary"));shot("locale-\(lang)-glossary")}
 }
}
