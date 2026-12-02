# Lab L2 · answers.md (TH)

ชื่อ-สกุล:ทักษ์ดนัย นิยมทรัพย์ 
รหัสนักศึกษา:67122382
ลิงก์ repo:(https://github.com/premmybabyloveyou/Coe67-332/tree/main/lab02_grade)

## Q1 · ลำดับเงื่อนไข
ทำไม if ใน `gradeFor()` ต้องเรียงจาก A ลงมา? ถ้าย้าย `if (score >= 50) return 'D';` ขึ้นเป็นบรรทัดแรก `gradeFor(85)` จะได้อะไร? และทำไมคะแนน 101 ต้อง throw แทนการคืน F?
Ans: เพราะว่าเรียงจากมากไปน้อย เพราะใช้ if (score >= ) ที่สามารถคืนค่าทันทีเมื่อเงื่อนไขแรกเป็นจริง จึงต้องตรวจเกณฑ์สูงก่อนไปต่ำ และ ถ้าเอา >= 50 ('D') ไว้บนสุด gradefor(85) จะคืน D ทันที เพราะ 85 >= 50 เป็นจริงตั้งแต่บรรทัดแรก ในส่วน 101 ต้อง throw RangeError คะแนน 101 อยุ่นอกช่วง 0-100 การ throw ช่วยแจ้งว่าข้อมูลผิดปกติ แทนที่จะคืน F แล้วซ่อนบั็ก

## Q2 · null safety
ทำไม `nickname` เป็น `String?` แต่ `name` เป็น `String`? `nickname ?? name` ให้ค่าอะไรกับนักศึกษาแต่ละคนในแอปของคุณ?
Ans: name เป็น string? และ nickname เป็น string? สำหรับชื่อจริงต้องมี string เสมอ ส่วนชื่อเล่นไม่มีก็ได้จึงอนุญาตให้เป็น null (string?) ผลทดสอบ nickname ?? name ถ้ามีชื่อเล่นจะใช้ชื่อถ้าเป็น null จะใช้ชื่อจริง ใน student 


## Q3 · Layout
ตอนลบ `Expanded` รอบชื่อ คุณเห็นอะไร (คัดลอกข้อความ error) และเพราะอะไร? `LayoutBuilder` ใช้ค่าอะไรเลือก Row หรือ Column และทำไมดีกว่ากำหนดความกว้างตายตัว?
Ans: Expanded จะเกิดแทบเหลือง-ดำ เพราะ row ไม่จำกัดความกว้างของลูก ทำให้ชื่อยาวดันเกินขอบจอแทบที่จะตัดขึ้นบรรทัดใหม่ กับใส่ Expanded จะกำหนดขอบเขตให้่ข้อความตัดขึ้นบรรทัดใหม่ใหม่ได้
และในส่วน LayoutBuilder จะเป็นการเลือก Row หรือ Colum ดูจากความกว้างพื้นที่จริงเทียบกับ breakpoint (600) กว้าง 600 เป็น Row ไม่เกิน 600 เป็น colum ซึ่งยืดหยุุ่นอและแม่นยำกว่าการใช้ความกว้างที่ตายตัว เพราะเราอิงตามพื้นที่จริงที่แสดงผล

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | score ของ Nok = 85 (ค่าเดิม) | วงกลมแสดง A | A |
| Boundary | แก้เป็น 80 แล้วกด r | A | A |
| Boundary | แก้เป็น 79.9 แล้วกด r | B+ | B+ |
| Boundary | แก้เป็น 49.9 แล้วกด r | F | F |
| Failure | แก้เป็น 101 แล้วกด r | จอแดง RangeError (แล้วแก้กลับเป็น 85) | จอแดงแล้ว RangeError |
| Layout | หมุนจอเป็นแนวนอน | การ์ด 3 ใบในแถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ | การ์ด 3 ใบในแถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ |
| Automated | `flutter test` | “All tests passed!” | All other tests passed! |

## การใช้ AI
(ใช้ AI ไหม ตัวไหน ใช้ทำอะไร · ไม่ใช้ เขียนว่า “ไม่ใช้”)
ใช้ครับ ใช้เป็น gemini ใช้เพื่อดูตรง source code ตรง floder test file widget_test.dart เกิด line ที่มี error คือก่อนหน้านี้เป็น myapp ใช้แก้เป็น gradeapp 
---

# Lab L2 · answers.md (EN)

Name:Takdanai Niyomsap 
Student ID:67122382
Repo link:https://github.com/premmybabyloveyou/Coe67-332/tree/main/lab02_grade

## Q1 · Order of checks
Why must the ifs in `gradeFor()` go from A down? If `if (score >= 50) return 'D';` were the first check, what would `gradeFor(85)` return? And why does 101 throw instead of returning F?
Ans: Because it is sorted from highest to lowest, because it uses if (score >= ) which can return the value immediately when the first condition is true, it has to check the high criteria first to the low criteria, and if >= 50 ('D') is at the top, gradefor(85) will return D immediately because 85 >= 50 is true from the first line. In the 101 section, we have to throw RangeError. Score 101 is outside the range 0-100. Throwing helps to indicate that the data is abnormal instead of returning F and hiding the bug.

## Q2 · null safety
Why is `nickname` a `String?` but `name` a `String`? What does `nickname ?? name` give for each student in your app?
Ans: Is 'name' a string? And is 'nickname' a string? A real name must always be a string, while a nickname doesn't have to, so it can be null (string?). Test result: nickname ?? name. If there's a nickname, use the first name; if it's null, use the first name. (In student)

## Q3 · Layout
When you removed the `Expanded` around the name, what did you see (copy the error text), and why? What value does `LayoutBuilder` use to pick Row or Column, and why is that better than a fixed width?
Ans: Expanded will cause a yellow-black stripe because row does not have a width limit for the child, causing long names to overlap the edges of the screen and break to a new line. Adding Expanded will define the boundaries so that the text can break to a new line.
And in the LayoutBuilder section, it will select a Row or a Column based on the actual width of the area compared to the breakpoint (600). A width of 600 is a Row, less than 600 is a column, which is more flexible and accurate than using a fixed width because we are based on the actual area that is displayed.

## Test table

| Type | Input or action | Expected | Actual |
|---|---|---|---|
| Normal | Nok’s score = 85 (as given) | the circle shows A | A |
| Boundary | change it to 80, press r | A | A |
| Boundary | change it to 79.9, press r | B+ | B+ |
| Boundary | change it to 49.9, press r | F | F |
| Failure | change it to 101, press r | red screen, RangeError (then set it back to 85) | red screen, RangeError |
| Layout | rotate to landscape | 3 cards in one row, the long name wraps, no stripes | 3 cards in one row, the long name wraps, no stripes |
| Automated | `flutter test` | “All tests passed!” | All other tests passed! |

## AI use
(Did you use AI? Which tool, and for what? If not, write “none”.)
Yes, I use it. I use Gemini to view the source code, specifically the test folder in the widget_test.dart file. It detects errors in the line that was previously myapp, and fixes it by changing it to gradeapp.
