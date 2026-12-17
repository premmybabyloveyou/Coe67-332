# Lab L4 · answers.md (TH)

ชื่อ-สกุล: ทักษ์ดนัย นิยมทรัพย์
รหัสนักศึกษา: 67122382
ลิงก์ repo: https://github.com/premmybabyloveyou/Coe67-332/tree/main/lab04_navigation

## Q1 · Story สู่โค้ด
แต่ละหน้าจอและลูกศร ตอบ story ข้อไหน? เลือกลูกศรหนึ่งเส้นบนแผนผัง แล้วชี้บรรทัด push/pop ที่ตรงกันในโค้ดของคุณ
Ans: Home ไป Add ใน (`/add`): รองรับ story การสร้าง Task ใหม่ โดย `HomeScreen` เรียก `Navigator.pushNamed<Task>(context, '/add')` และรอรับ `Task` ที่ส่งกลับเมื่อกดบันทึกใน `AddScreen` (`Navigator.pop<Task>(context, newTask)`).
- Home ไป Detail: รองรับ story การดูรายละเอียดและทำเครื่องหมายว่าเสร็จสิ้น โดยส่ง `task` ผ่าน constructor ของ `DetailScreen` และรับค่า `bool` กลับเมื่อ `pop`.
- (`Home ไป Add`): ใน `home_screen.dart` ใช้ `final result = await Navigator.pushNamed<Task>(context, '/add');` และใน `add_screen.dart` ใช้ `Navigator.pop<Task>(context, newTask);`.

## Q2 · การไหลของข้อมูล
ทำไม Detail รับ Task ทาง constructor และ Home `await` ผลลัพธ์ แทนที่หน้าจออื่นจะแก้ลิสต์ของ Home เอง? ถ้าผู้ใช้กด back ค่าที่ได้คืออะไร และโค้ดคุณรับมืออย่างไร?
Ans: ทำไม Detail รับ Task ทาง constructor และ Home await ก็เพราะว่า เพื่อให้ HomeScreen เป็นศูนย์กลางและเจ้าของ state (_tasks) เพียงจุดเดียว หน้าจอย่อยอย่าง AddScreen และ DetailScreen จึงไม่ต้องเข้าถึงหรือแก้ไขลิสต์ของ HomeScreen โดยตรงทำให้โค้ดอ่านง่าย ดูแลง่าย และรู้ชัดเจนว่า setState ที่เปลี่ยนรายการเกิดขึ้นที่ HomeScreen เท่านั้น

ถ้าผู้ใช้กด back ค่าที่ได้คืออะไร และโค้ดรับมืออย่างไร เมื่อผู้ใช้กดปุ่ม back ค่าที่ส่งกลับมาจาก Navigator.push จะเป็น null (ไม่ใช่ Task หรือ true) โค้ดใน HomeScreen จึงเช็ก if (!mounted || task == null) return; ใน _openAdd() และ if (!mounted || done != true) return; ใน _openDetail() เพื่อป้องกัน error และไม่แก้ไขลิสต์เมื่อผู้ใช้ยกเลิก

## Q3 · Lifecycle
log ของคุณแสดงลำดับอะไร (วาง log จริง) เพราะอะไร และแอปจริงควรบันทึกอะไรใน `onPause`?
flutter: Detail: initState
flutter: Detail: dispose
flutter: Detail: initState
flutter: App: paused
flutter: Detail: dispose

log แสดงให้เห็นว่าเปิดเข้าและกด back ออกจาก DetailScreen รอบแรก (initState แล้ว dispose ทันที) จากนั้นเปิดเข้าใหม่อีกครั้ง (initState) แล้วพับแอปไปเบื้องหลังจน AppLifecycleListener เรียก onPause (App: paused) ก่อนเปิดกลับมาและกด back ออกจากหน้าจอ (dispose). เหตุผลที่เรียงแบบนี้เพราะ initState() ทำงานครั้งเดียวตอนสร้าง state ของหน้าที่ถูก push เข้ามา ส่วน App: paused เกิดเมื่อแอปถูกย้ายไปอยู่เบื้องหลัง และ dispose() ทำงานครั้งเดียวตอนหน้าจอถูก pop ออกจาก navigation stack. ในแอปจริงควรบันทึกข้อมูลที่ยังไม่ได้เซฟหรืออาจหายเมื่อแอปถูกระบบจัดการในเบื้องหลัง

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | + → พิมพ์ “Lab report” → Enter | แถวใหม่ “Lab report” สถานะ Open | แถวใหม่ “Lab report” สถานะ Open |
| Boundary | + → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม | อยู่หน้า Add ไม่มีอะไรเพิ่ม |
| Failure | + → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash | ลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash |
| Normal | แตะแถว → Mark done | แถวนั้นแสดง Done | แถวนั้นแสดง Done |
| Lifecycle | เปิดแถว → ปุ่ม Home → เปิดแอปอีกครั้ง → back | initState → paused → dispose | initState → paused → dispose |

## การใช้ AI
(ใช้ AI ไหม ตัวไหน ใช้ทำอะไร · ไม่ใช้ เขียนว่า “ไม่ใช้”)
ใช้ AI (Gemini) ช่วยอธิบายลำดับ log ของ widget และ app lifecycle ใน Q3, ช่วยแก้ปัญหาการเปิดเครื่องจำลอง (iOS Simulator / Android Emulator) เพื่อเก็บ log lifecycle โดยโค้ดและคำตอบสุดท้ายตรวจสอบและปรับแก้ด้วยตนเอง
---

# Lab L4 · answers.md (EN)

Name: Takdanai Niyomsap
Student ID: 67122382
Repo link: https://github.com/premmybabyloveyou/Coe67-332/tree/main/lab04_navigation

## Q1 · Story to code
Which story does each screen and arrow meet? Pick one arrow on your map and point at the matching push/pop line in your code.
Ans:Which user story does each screen and arrow correspond to? Select one arrow on the diagram and point to the corresponding `push`/`pop` line in your code.
Ans: Home to Add (`/add`): Supports the user story of creating a new task. The `HomeScreen` calls `Navigator.pushNamed<Task>(context, '/add')` and waits for a `Task` object to be returned when the user saves the task in the `AddScreen` (via `Navigator.pop<Task>(context, newTask)`).
- Home to Detail: Supports the user story of viewing task details and marking a task as complete. A `task` object is passed via the `DetailScreen` constructor, and a `bool` value is returned upon `pop`.
- (`Home to Add`): In `home_screen.dart`, the code uses `final result = await Navigator.pushNamed<Task>(context, '/add');`, and in `add_screen.dart`, it uses `Navigator.pop<Task>(context, newTask);`.

## Q2 · Data flow
Why does Detail get the Task by constructor, and Home `await` a result, instead of the other screens changing Home’s list? What comes back when the user presses back, and how does your code handle it?
Ans:Why Detail receives Task via its constructor and Home awaits the result:
This keeps HomeScreen as the single source of truth and owner of the _tasks state. Sub-screens like AddScreen and DetailScreen don't need to access or mutate HomeScreen's list directly, making the code easier to read and maintain, and making it clear that setState changes to the list happen only in HomeScreen.

What happens if the user presses back, and how the code handles it:
When the user presses back, the value returned from Navigator.push is null (rather than a Task or true). HomeScreen checks if (!mounted || task == null) return; in _openAdd() and if (!mounted || done != true) return; in _openDetail() to avoid errors and leave the list unchanged when the user cancels.

## Q3 · Lifecycle
What order does your log show (paste the real log), why, and what should a real app save in `onPause`?
Ans:
flutter: Detail: initState
flutter: Detail: dispose
flutter: Detail: initState
flutter: App: paused
flutter: Detail: dispose

The log shows entering and immediately pressing back from DetailScreen on the first run (initState then dispose), then entering it again (initState) and sending the app to the background so AppLifecycleListener triggers onPause (App: paused) before returning and pressing back out of the screen (dispose). This order occurs because initState() runs once when the state of the pushed screen is created, App: paused occurs when the app moves to the background, and dispose() runs once when the screen is popped from the navigation stack. In a real app, you should save unsaved data or state that could be lost when the system manages background apps—such as draft text or the latest screen state—and pause resource-heavy work like timers or listeners to prevent data loss and save battery.

## Test table

| Type | Input or action | Expected | Actual |
|---|---|---|---|
| Normal | + → type “Lab report” → Enter | new row “Lab report”, Open | new row “Lab report”, Open |
| Boundary | + → type only spaces → Enter | stays on Add, nothing added | stays on Add, nothing added |
| Failure | + → back arrow, nothing typed | Home, list unchanged, no crash | Home, list unchanged, no crash |
| Normal | tap a row → Mark done | that row shows Done | that row shows Done |
| Lifecycle | open a row → Home button → reopen the app → back | initState → paused → dispose | initState → paused → dispose |

## AI use
(Did you use AI? Which tool, and for what? If not, write “none”.)
(Do you use AI? If so, which one(s) and for what purpose? If not, state “None”.)
I used AI (Gemini) to help explain the sequence of logs related to widget and app lifecycles in Q3, and to troubleshoot issues with launching simulators (iOS Simulator / Android Emulator) for the purpose of capturing lifecycle logs. All code and final answers were personally verified and refined by me.
