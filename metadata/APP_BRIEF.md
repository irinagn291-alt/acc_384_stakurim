<!-- gf-brief source=74ece0a25f809de8389db3274b75fbcfff7d46a63379e9047dc11172a82250ea written=2026-11-27T14:54:54+03:00 -->
# Stakurim

## What it is

Stakurim is an offline course for beginners who want to understand blockchain, public and private keys, wallets, and digital safety. It teaches through short illustrated lessons, quizzes with explanations, and a final exam that earns a personal certificate of completion.

## Launch and onboarding

1. On an ordinary cold launch, the app opens directly to “Course” in dark mode. There is no onboarding sequence, sign-in screen, or first-launch permission prompt.
2. The first screen shows “Stakurim”, “Earn knowledge. Nothing else.”, the two-line headline “Understand blockchain.” / “Protect your keys.”, “12 lessons · Always available offline”, and “Personal learning record”. On a fresh installation, “Course progress” reads “0 / 12”, and “Learning streak” shows “0 days” and “0 · completed”.
3. Tap “TODAY’S LESSON” with the displayed lesson title, or tap any numbered lesson card. The first lesson is a choice, and the featured lesson depends on the current date.
4. The bottom tabs are “Course”, “Glossary”, “Certificate”, and “Settings”. Opening a learning reminder can take the user directly to the lesson of the day.

## Screens

### “Course”

- “Course progress” shows lessons completed out of 12 and a progress bar. “Learning streak” shows consecutive study days and the total number of distinct study days beside “completed”.
- “TODAY’S LESSON” opens the featured lesson, even if it has already been completed. The course illustration is labeled “Network”.
- Each numbered card opens the lesson named on it, shows “4 min read”, and gains a checkmark on completion. All 12 cards are available from the start.

| Group | Lesson cards, in order |
| --- | --- |
| “01 / Foundations” | “A shared record”, “Hashes connect the blocks”, “Agreement without a single keeper”, “Transactions and confirmation” |
| “02 / Keys & wallets” | “Public and private keys”, “What a wallet really holds”, “Recovery without exposure”, “Networks and destinations” |
| “03 / Safety in practice” | “Spot the phishing request”, “Read before you approve”, “Build a safer routine”, “Respond to a suspected incident” |

- “Final exam” says “Complete all 12 lessons, then answer 12 questions. At least 10 correct answers unlock your certificate. You can retry freely.” The disabled “Complete all lessons first” button becomes “Begin exam” after all 12 lessons are complete. “Begin exam” opens the exam.

### Lesson

- The navigation bar shows the lesson number, such as “01 / 12”. The system back control returns to “Course”. The screen shows the group, lesson title, reading, “Visual explanation”, and “Remember this”.
- The diagrams are static. Depending on the lesson, they show “Network” or “Records” with “01”, “02”, and “03”, “Fingerprint” with “#A7”, “#B2”, and “#C9”, “Private” and “Public”, or “Pause”, “Read”, and “Verify”.
- “Check your understanding” opens the two-question “Lesson quiz”. After a lesson is complete, “Record today’s review” logs study for the current day and changes to the disabled “Review recorded”.

### “Lesson quiz” and “Final exam”

- Each screen shows the current position, such as “Question 1 / 2” or “Question 1 / 12”, a progress bar, the prompt, and tappable answer choices. The lesson quiz shuffles its two questions. The final exam draws one question from each lesson and shuffles the order.
- Select an answer, then tap “Check answer”. The app locks the choices, marks the correct answer, and shows an explanation under “Correct” or “Let’s review”. “Next question” advances. On the last question, “See results” records the attempt and opens the result.
- The close icon has the accessibility label “Leave”. During an attempt it opens “Leave quiz?” with “Answers in this attempt will be lost. Completed lessons stay saved.” Choose “Leave” to discard the attempt or “Keep learning” to return to it. On the results screen, the close icon dismisses it directly.
- Results show the score and either “Knowledge secured” or “Keep learning”. “Done” returns to the screen that opened the quiz or exam. A failed result also has “Try again”, which restarts the same question set in the same order. Opening a new attempt from a lesson or exam entry point can change the order or, for the exam, the questions drawn.

| Result | Exact message |
| --- | --- |
| Lesson passed | “You answered both questions correctly. This lesson is complete.” |
| Lesson failed | “Review the explanations and try again. Both answers must be correct to complete this lesson.” |
| Exam passed | “Your certificate is ready. It records completion of this educational course.” |
| Exam failed | “You need 10 of 12 correct answers. Review the lessons and try again at any time.” |

### “Glossary”

- “Search terms” filters the alphabetized cards by term or definition. Clear the search to restore the full list. Each card shows a term and its definition.
- The 20 terms are “Address”, “Block”, “Blockchain”, “Confirmation”, “Consensus”, “Custodial service”, “Digital signature”, “Finality”, “Hash”, “Network fee”, “Node”, “Permission”, “Phishing”, “Private key”, “Public key”, “Recovery phrase”, “Self-custody”, “Smart contract”, “Transaction”, and “Wallet”.
- An unmatched search shows “No matching terms” and “Try a shorter word. All definitions are stored offline.”

### “Certificate”

- Before passing the exam, it shows “Build your knowledge, one lesson at a time.”, the same instructions as “Final exam” on “Course”, a progress bar, and a count such as “0 / 12 · completed”. The disabled “Complete all lessons first” button becomes “Begin exam” after all 12 lessons are complete.
- After passing, it shows “Your knowledge, documented.” The certificate includes “Stakurim”, “Certificate of completion”, “Blockchain & digital safety”, the learner name, the date first earned, “Completed 12 lessons and passed the final knowledge exam.”, and “Educational record only. No professional accreditation or financial qualification.”
- “Name on certificate” updates the preview as the user types and saves up to 80 characters. The keyboard offers “Done”. An empty or whitespace-only name displays “Independent learner”.
- “Create & share PDF” opens the system share sheet with a one-page certificate. The PDF also includes “Earn knowledge. Nothing else.” Sharing destinations depend on the device.

### “Settings”

- “Learning reminders” says “Choose a daily lesson reminder. An evening reminder is scheduled only while your learning streak is active and you have not studied today. All reminders stay on this device.”
  - “Daily lesson” is off initially. Turning it on reveals “Lesson time”, a time picker that initially shows 10:00 in the device’s time format. With permission, it schedules a repeating reminder. The notification reads “Lesson ready” and “A few minutes for technology and digital safety.”
  - “Protect my streak at 20:00” is off initially. With permission, it schedules an evening reminder when there is an active streak and no study has been recorded for that day. Studying cancels that day’s reminder and can move it to tomorrow. The notification reads “Keep your learning streak” and “You have not studied today. A short review keeps your streak going.” Both notifications open the current daily lesson.
  - “Enable reminders” asks for notification permission. If permission is denied, the screen shows “Notifications are disabled in system settings. Your lessons and progress still work.” and “Open system settings”, which opens the app’s page in iOS Settings.
- “Export file” opens the system save picker with the suggested name “Stakurim - Learning record”. It exports completed lessons, best scores, study dates, and the certificate date. “Import file” opens the system picker for a compatible Stakurim learning record. It adds completed lessons and study dates, keeps the higher score for each quiz or exam, and keeps the earliest certificate date. A successful import shows “File imported”. Picker or transfer errors display the system’s localized message in this section.
- “Privacy & learning” says “No ads, purchases, analytics or tracking. No wallet connection, transactions or investment recommendations. This app teaches technology and safety. Progress is stored locally; optional iCloud sync uses your private Apple account. The PDF is shared only when you choose.” The screen also shows “Language follows system settings”, “Earn knowledge. Nothing else.”, and “Stakurim · 1.3.1 (1137)”. Despite the iCloud wording, the screen provides manual export and import, and automatic iCloud progress sync is unavailable.

### “Learning at a glance”

- The system widget gallery describes it as “Today’s lesson, your progress and your course map.”
- The small Home Screen widget shows “Stakurim”, “TODAY’S LESSON”, the lesson title, and the completion count. Tapping it opens that lesson.
- The medium widget shows “Stakurim”, the completion count and bar, streak in “days”, and “Course progress”. The large widget adds “Course map”, counts for each of the three course groups, “Lesson checks”, and “Certificate” status. Tapping either opens “Course”.
- The Lock Screen variants show a circular completion count, inline “Lesson ready”, or rectangular “Lesson ready” with the lesson title. Tapping them opens the featured lesson.

## Features

- “12 lessons · Always available offline”, with “Visual explanation” diagrams and “Remember this” takeaways.
- “TODAY’S LESSON”, “Course progress”, “Learning streak”, and “Record today’s review”.
- “Lesson quiz” with immediate explanations and “Final exam” with free retries.
- “Glossary” with 20 bundled definitions and “Search terms”.
- “Certificate of completion” with optional “Name on certificate” and “Create & share PDF”.
- “Learning reminders” with “Daily lesson”, “Lesson time”, and “Protect my streak at 20:00”.
- Manual progress transfer through “Export file” and “Import file”.
- “Learning at a glance” Home Screen and Lock Screen widgets.

## Behaviours that can look like bugs

- **The exam and certificate start locked.** “Complete all lessons first” stays disabled until all 12 lesson quizzes have been passed with 2 / 2. Reading a lesson alone leaves it incomplete. Tap “See results” after the last answer to record the attempt. Once “Begin exam” is available, score at least 10 / 12 to open the certificate.
- **Answer checking requires a selection.** “Check answer” stays disabled until an option is chosen. After checking, the options stop responding so the user can read the explanation. Tap “Next question” or “See results” to continue. A swipe cannot dismiss the quiz. Use the close icon and “Leave”, or choose “Keep learning” to stay.
- **A failed attempt still counts as study.** Reaching the result saves the best score and records that day for “Learning streak”. Multiple attempts and reviews on one date count as one study day. The streak includes a run ending yesterday until today’s study is recorded or a full day is missed.
- **A recorded review disables its button for that visit.** “Record today’s review” only appears on completed lessons. After tapping it, “Review recorded” is disabled. Reopening the lesson can show the action again, but recording again on the same date does not increase the study-day count.
- **The featured lesson can be familiar.** “TODAY’S LESSON” rotates through all 12 by date, including completed lessons. Tap a different numbered card to study another topic.
- **A glossary search can leave the screen empty.** “No matching terms” means the query matched neither a term nor a definition. Shorten or clear “Search terms”.
- **A reminder switch alone does not grant permission.** Use “Enable reminders” while permission is undecided or “Open system settings” after denial. “Lesson time” only appears with “Daily lesson” on. The evening switch needs an active streak and an eligible future 20:00. If 20:00 has already passed on an unstudied day, an evening alert is not added retroactively.
- **The certificate accepts a blank name.** “Independent learner” is the default and the certificate can be shared with it. Edit “Name on certificate” to personalize it. The exam remains accessible from “Course” after the certificate is earned.
- **Import merges progress.** “Import file” expects a compatible Stakurim learning record. Use one produced by “Export file” if the picker or app rejects the selection. Importing an older record does not roll back newer progress.
- **App alerts can interrupt a flow.** “Something needs attention” has an “OK” button. A progress storage error says “Storage could not be updated. Keep the app open and try again.” A PDF error says “The PDF could not be created. Please try again.” In the exceptional case where course content cannot open, the fallback shows “Stakurim” and “Course content could not be opened. Please reinstall the app.” Its alert title appears as “error” with “OK”.

## Starter content and resume

All 12 illustrated lessons, their 24 quiz questions and explanations, and the 20 glossary entries are bundled and available immediately. A fresh installation has no sample progress, completed lessons, study dates, scores, certificate, or learner name.

Completed lessons, best scores, study dates, the certificate date and name, and reminder choices persist across launches. An unfinished quiz or exam can continue while its screen remains open, including after choosing “Keep learning” in the exit dialog. Leaving the quiz or relaunching the app discards the in-progress attempt. Reading position is not saved for resume.

## Permissions

- **Notifications for alerts and sounds.** Requested only when the user taps “Enable reminders” in “Settings”. The system supplies the permission prompt. There is no app-specific usage-description string. If denied, the app shows “Notifications are disabled in system settings. Your lessons and progress still work.”
- The export, import, and share flows use system pickers or the share sheet for the destination or item the user chooses.

## Absent

Login or app accounts, in-app purchase, ads, analytics, user-generated posts or shared content, account deletion, and an App Tracking Transparency prompt are absent. The only free-text input outside search and system pickers is the optional local “Name on certificate”. The app has no wallet connection, transactions, investment recommendations, or monetary rewards.

## Data and support

Progress, reminder preferences, and the certificate name stay on the device by default. “Export file” allows the user to save a copy of the learning record to a chosen location. “Import file” can bring that progress to another installation. The transfer does not include the certificate name or reminder preferences. “Create & share PDF” can send the certificate, including the displayed learner name, to a destination the user selects. The app has no on-screen “Contact” or “Support” control.

## Scanning and health

None.

## Platform

- iPhone and iPad, with a minimum of iOS 17.4. iPhone supports upright portrait and both landscape orientations. iPad also supports upside-down portrait. Wider layouts use two columns on “Course” and can place the lesson reading beside the diagram.
- No region selector or region-specific feature gate appears in the native interface. Course content and interface copy follow the system’s preferred supported language: English, German, French, or Brazilian Portuguese. English is the fallback. Dates, reminder times, and system controls follow device settings. “Stakurim” is the display name in all four languages.
- Localized navigation and primary control labels include the following. System picker, keyboard, share, and permission controls use iOS’s labels.

| English | German | French | Brazilian Portuguese |
| --- | --- | --- | --- |
| “Course” | “Kurs” | “Cours” | “Curso” |
| “Glossary” | “Glossar” | “Glossaire” | “Glossário” |
| “Certificate” | “Zertifikat” | “Certificat” | “Certificado” |
| “Settings” | “Einstellungen” | “Réglages” | “Ajustes” |
| “TODAY’S LESSON” | “LEKTION DES TAGES” | “LEÇON DU JOUR” | “LIÇÃO DO DIA” |
| “Check your understanding” | “Wissen überprüfen” | “Vérifier ses connaissances” | “Verificar conhecimento” |
| “Record today’s review” | “Heutige Wiederholung speichern” | “Enregistrer la révision du jour” | “Registrar revisão de hoje” |
| “Review recorded” | “Wiederholung gespeichert” | “Révision enregistrée” | “Revisão registrada” |
| “Lesson quiz” | “Lektionsquiz” | “Quiz de la leçon” | “Quiz da lição” |
| “Final exam” | “Abschlussprüfung” | “Examen final” | “Exame final” |
| “Complete all lessons first” | “Zuerst alle Lektionen abschließen” | “Terminez d’abord toutes les leçons” | “Conclua todas as lições primeiro” |
| “Begin exam” | “Prüfung starten” | “Commencer l’examen” | “Começar exame” |
| “Check answer” | “Antwort prüfen” | “Vérifier la réponse” | “Verificar resposta” |
| “Next question” | “Nächste Frage” | “Question suivante” | “Próxima pergunta” |
| “See results” | “Ergebnis ansehen” | “Voir les résultats” | “Ver resultados” |
| “Done” | “Fertig” | “Terminer” | “Concluir” |
| “Try again” | “Erneut versuchen” | “Réessayer” | “Tentar novamente” |
| “Leave” | “Verlassen” | “Quitter” | “Sair” |
| “Keep learning” | “Weiterlernen” | “Continuer” | “Continuar” |
| “Search terms” | “Begriffe suchen” | “Rechercher un terme” | “Buscar termos” |
| “Name on certificate” | “Name auf dem Zertifikat” | “Nom sur le certificat” | “Nome no certificado” |
| “Create & share PDF” | “PDF erstellen & teilen” | “Créer et partager le PDF” | “Criar e compartilhar PDF” |
| “Daily lesson” | “Tägliche Lektion” | “Leçon quotidienne” | “Lição diária” |
| “Lesson time” | “Lernzeit” | “Heure de la leçon” | “Horário da lição” |
| “Protect my streak at 20:00” | “Lernserie um 20:00 sichern” | “Préserver ma série à 20 h” | “Manter sequência às 20h” |
| “Enable reminders” | “Erinnerungen aktivieren” | “Activer les rappels” | “Ativar lembretes” |
| “Open system settings” | “Systemeinstellungen öffnen” | “Ouvrir les réglages système” | “Abrir ajustes do sistema” |
| “Export file” | “Datei exportieren” | “Exporter un fichier” | “Exportar arquivo” |
| “Import file” | “Datei importieren” | “Importer un fichier” | “Importar arquivo” |
| “File imported” | “Datei importiert” | “Fichier importé” | “Arquivo importado” |
| “Learning at a glance” | “Lernen auf einen Blick” | “Apprentissage en un regard” | “Aprendizado de relance” |

## Category

Education
