# Lab L3 · answers.md (TH)

ชื่อ-สกุล:ทักษ์ดนัย นิยมทรัพย์
รหัสนักศึกษา: 67122382
ลิงก์ repo: https://github.com/premmybabyloveyou/Coe67-332/tree/main/lab03_register

## Q1 · Requirement → โค้ด
เลือก AC หนึ่งข้อจาก AC3–AC5 ชี้บรรทัดใน `validators.dart` ที่ทำให้ผ่าน และบอกว่า test ใด (ชื่อ test หรือแถวในตาราง) ตรวจ AC นั้น ถ้า requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี” ต้องแก้ตรงไหน?
Ans : ใน fucntion validateStudaentTd 
if (!RegExp(r'^\d+$').hasMatch(text)) return 'Digits only';
if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';
จาก Test Unit test (test/validators_test.dart) 
'AC3:student ID with a letter is Digits Only'
'AC3:6 and 11 digits are rejected, 7 and 10 are OK'
Widget test : 'AC3: student ID errors'
ตารางทดสอบ: แถว AC3 ทั้ง 2 แถว (“67a22382” “Digits only” และ “671223”  “Must be 7–10 digits”

หาก Requirement เปลี่ยนเป็น รหัส 8 หลัก:
ต้องแก้เงื่อนไขการตรวจความยาวในฟังก์ชัน validateStudentId จาก if (text.length < 7 || text.length > 10)
if (text.length != 8) return 'Must be 8 digits'; และอัพเดทข้อความ

## Q2 · Event flow
ไล่ตั้งแต่กด Register จนเห็น SnackBar มีอะไรทำงานตามลำดับ? ทำไม `_count++` ต้องอยู่ใน `setState` แต่การแสดง SnackBar ไม่ต้อง?
Ans: กดปุ่ม register เพื่อเรียก _register() และ _formkey.currentState!.validate() เพื่อ check ทั้ง 4 ช่อง ถ้ามีช่องผิดจะขึ้น error ใต้ช่อง ถ้าผ่านหมด setState(() {_count++; }) เพิ่มตัวนับและ update หน้าจอ เรียก showSnackbar แสดงแถบแจ้งเตือนด้านล่าง เรียก .clear() ล้างข้อความทั้ง 4 ช่อง
ทำไม _count ต้องอยู่ใน setState แต่ Snackbar ไม่ต้อง
เพราะว่า _count เป็นตัวแปรที่โชว์หน้าจอ ต้องอยู่ใน setState เพื่อให้ Flutter วาดหน้าจอใหม่แล้วตัวเลขขยับตาม
ส่วน Snackbar เป็นคำสั่งให้ขึ้นแถบแจ้งเตือนขึ้นมาเองโดยตรง ไม่ได้พึ่งการวาดหน้าจอใหม่จากตัวแปร state จึงไม่ต้องใส่ใน setState


## Q3 · ลำดับการตรวจและค่าขอบ
ทำไม `validateStudentId` ตรวจ ว่าง → ตัวเลข → ความยาว ตามลำดับนี้? เลือกค่าขอบ 2 ค่าของ Year และ 2 ค่าของ Student ID ที่คุณทดสอบ แล้วบอกว่าทำไมเลือกค่านั้น
Ans:ทำไมต้องตรวจ ว่าง ตัวเลข ความยาว
ว่างก่อน: ยังไม่กรอกอะไรเลย ต้องแจ้ง 'Required' ก่อน
ตัวเลขถัดมา: ถ้ามีตัวอักษรปน (เช่น '67@2238') ต้องแจ้ง 'Digits only' ก่อน ไม่ใช่ไปวัดจำนวนหลัก

ความยาวสุดท้าย: พอรู้แล้วว่ามีข้อมูลและเป็นตัวเลขล้วน ค่อยเช็กว่าครบ 7–10 หลักไหม
ค่าขอบ 2 ค่าที่เลือกและเหตุผล
Year (เกณฑ์ 1–8):
0 เทสต์ขอบนอกฝั่งต่ำสุด ไม่ผ่านจริง
8 → เทสต์ขอบในฝั่งสูงสุด วผ่านจริง (ไม่พลาดไปเขียน >= 8)

Student ID เกณฑ์ 7–10 หลัก:
671223 (6 หลัก)  เทสต์สั้นกว่าเกณฑ์ 1 หลัก ว่าไม่ผ่านจริง
6712238 (7 หลัก)  เทสต์ความยาวต่ำสุดที่ต้องผ่านจริง

## ตารางทดสอบ
ตารางนี้ผมเปลี่ยนผล test เป็นชื่อ และ รหัสตัวเองครับ
| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| AC1 | ทุกช่องว่าง กด Register | “Required” 4 ช่อง ไม่มี SnackBar | “Required” 4 ช่อง ไม่มี SnackBar |
| AC2 | Name “  Takadani Niyomsap  ” ช่องอื่นถูก | SnackBar “Registered:  Takdanai Niyomsap(67122382)” | ขึ้น SnackBar “Registered:  Takdanai Niyomsap(67122382) |
| AC3 | Student ID “67@22382” | “Digits only” | Digital only |
| AC3 | Student ID “671223” (6 หลัก) | “Must be 7–10 digits” | ต้อง 7 หลัก - 10 ครับ |
| AC4 | Email “takdanai@mail” | “Invalid email” | Invalid email |
| AC5 | Year 0 แล้ว 9 | “Must be 1–8” ทั้งสองค่า | Must be 1–8” ทั้งสองค่า |
| AC5 | Year 1 แล้ว 8 | ผ่าน ไม่มี error | ผ่าน |
| AC6 | กรอกถูกทุกช่อง กด Register | SnackBar ช่องว่างหมด “Registered: 1” | Registered: 1 |

## การใช้ AI
(ใช้ AI ไหม ตัวไหน ใช้ทำอะไร · ไม่ใช้ เขียนว่า “ไม่ใช้”)
Ans:ใช้ ครับ เป็น gemimi ครับ ใช้เพื่อ อ่าตอนแรก code test register page ตรงบรรทัด await tester.pumpWidget(const RegisterApp()); ขึ้น line แดง ว่าเกิดอะไรขึ้นกับบรรทัดนี้ เลยได้คำตอบมาว่า เพราะไฟล์ lib/main.dart ก่อนหน้านี้ใช้ชื่อ class หลักว่า Lab3App เลยไม่ตรงกับชื่อไฟล์ test ที่เรียกใช้กับ registerapp ครับ
---

# Lab L3 · answers.md (EN)

Name:Takdanai Niyomsap
Student ID: 67122382
Repo link: https://github.com/premmybabyloveyou/Coe67-332/tree/main/lab03_register

## Q1 · Requirement → code
Pick one of AC3–AC5. Point at the line in `validators.dart` that satisfies it, and say which test (test name or table row) checks it. If the requirement became “exactly 8 digits”, what would you change?
Ans: In the validateStudentTd function:
If (!RegExp(r'^\d+$').hasMatch(text)), return 'Numbers only';
If (text length less than 7 or greater than 10), return 'Must be 7–10 digits';

From the Unit Test (test/validators_test.dart):
'AC3:Student ID contains only alphanumeric characters'
'AC3:6 and 11 digits rejected, 7 and 10 are OK'
Widget test: 'AC3:Student ID error'
Test table: Both AC3 rows (“67a22382” “Digits only” and “671223” “Must be 7–10 digits”)

**Requirement must be an 8-digit ID:
How long will the conditional solution take in the function? validateStudentId from if (text.length < 7 || text.length > 10)
if (text.length != 8) return 'Must be 8 digits'; and update the message.


## Q2 · Event flow
Trace what runs, in order, from tapping Register to seeing the SnackBar. Why must `_count++` be inside `setState`, while showing the SnackBar does not need it?
Ans: Pressing the register button calls _register() and _formkey.currentState!.validate() to check all four fields. If any field is incorrect, an error will appear below it. If all fields pass, setState(() {_count++; }) increments the counter and updates the screen. Call showSnackbar to display the notification bar at the bottom. Call .clear() to clear all four fields.
Why does _count need to be in setState but Snackbar doesn't?
Because _count is a variable that is displayed on the screen and must be in setState so that Flutter redraws the screen and the number changes accordingly.
Snackbar, on the other hand, is a command that directly displays the notification bar. It doesn't rely on redrawing the screen from the state variable, so it doesn't need to be in setState.

## Q3 · Order of checks and boundaries
Why does `validateStudentId` check empty → digits → length in this order? Name 2 boundary values for Year and 2 for Student ID that you tested, and say why you chose them.
Ans: Why check for blank spaces, numbers, and length?
Blank first: Nothing has been entered yet. Must indicate 'Required' first.
Next, numbers: If there are letters mixed in (e.g., '67@2238'), must indicate 'Digits only' first, not the number of digits.

Final length: Once it's known that there is data and it's all numbers, check if it's 7-10 digits long.
Two selected boundary values ​​and reasons:
Year (criterion 1-8):
0: Tests the lowest outer boundary; fails.
8: Tests the highest inner boundary; passes (does not miss writing >= 8).

Student ID (criterion 7-10 digits):
671223 (6 digits): Tests for being one digit shorter than the criterion; fails.
6712238 (7 digits): Tests for the minimum length that must pass.


## Test table
this table here i'm change to test is me name and id too 
| Type | Input or action | Expected | Actual |
|---|---|---|---|
| AC1 | all fields empty, tap Register | “Required” ×4, no SnackBar | “Required” ×4, no SnackBar |
| AC2 | Name “  Takdanai Niyomsap  ”, the rest valid | SnackBar “Registered: Takdanai Niyomsap (67122382)” | Show SnackBar “Registered: Takdanai Niyomsap (67122382) |
| AC3 | Student ID “67@22382” | “Digits only” | Digits only |
| AC3 | Student ID “671223” (6 digits) | “Must be 7–10 digits” | Must be 7–10 digits |
| AC4 | Email “takdanai@mail” | “Invalid email” | Invalid email |
| AC5 | Year 0, then 9 | “Must be 1–8” for both | Must be 1–8 / 2value |
| AC5 | Year 1, then 8 | accepted, no error | pass |
| AC6 | all fields valid, tap Register | SnackBar, fields empty, “Registered: 1” | Registered: 1 |

## AI use
(Did you use AI? Which tool, and for what? If not, write “none”.)
Ans: Yes, it's called gemimi. It's used to... well, initially, in the test register page code, the line `await tester.pumpWidget(const RegisterApp());` showed a red line indicating what was happening. The answer was that the previous `lib/main.dart` file used the main class name `Lab3App`, which didn't match the name of the test file being used with `registerapp`.
