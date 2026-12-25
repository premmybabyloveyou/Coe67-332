# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล:ทักษ์ดนัย นิยมทรัพย์
รหัสนักศึกษา:67122382
ค่าของฉัน (จาก lib/config.dart): minTitle = 5 (_digit(0) = 2, 3 + (2 % 3) = 5)
 · maxPages = 600 (_digit(1) = 8, 300 + 100 * (8 % 5) = 600)

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (ไฟล์:บรรทัด):String? validateTitle(String? v) {
  final t = v?.trim() ?? '';
  if (t.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (t.length < minTitle) return 'ต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}
- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"abcd" ข้อความ error ที่ขึ้น: ต้องยาวอย่างน้อย 5 ตัวอักษร → screenshots/s2_error.png"` ข้อความ error ที่ขึ้น: ...  → screenshots/s2_error.png
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `" abcde  "`
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: ฟังก์ชันเรียก v?.trim() ?? '' เพื่อตัดช่องว่างหน้าและหลังออกก่อนตรวจว่าว่างไหมและก่อนเทียบความยาวกับ minTitle (5) จึงนับเฉพาะความยาวเนื้อหาจริงของชื่อหนังสือ (5 ตัวอักษร) ไม่ถูกช่องว่างหลอกให้ผ่านหรือตกผิดเงื่อนไข

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด):`lib/screens/home_screen.dart:<บรรทัดของ setState(() => book.finished = true)>`
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม:หลังกด "อ่านจบแล้ว" แล้วกลับมาที่ Home แถวนั้นจะยังไม่ขีดฆ่า ไอคอนยังไม่เปลี่ยน และตัวนับ `อ่านจบ m/n เล่ม` ยังไม่เพิ่มทันที (แม้ค่า `finished` ในออบเจกต์จะเปลี่ยนไปแล้ว) เพราะการแก้ field โดยตรงไม่แจ้ง Flutter ให้เรียก `build()` ของ `HomeScreen` ซ้ำเพื่อวาด UI ใหม่
- (ใส่ setState กลับคืนก่อนส่ง) = กดอ่านแล้วไม่สำเร็จ

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (ไฟล์:บรรทัด):`lib/screens/home_screen.dart:<บรรทัดเริ่ม>-<บรรทัดจบ>`
  ```dart
  final added = await Navigator.push<Book>(
    context,
    MaterialPageRoute(builder: (_) => const AddScreen()),
  );
  if (!mounted || added == null) return;
  setState(() => _books.add(added));

- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ได้ null (เพราะการกด Back ของระบบเทียบเท่า Navigator.pop(context) โดยไม่ส่งออบเจกต์ Book กลับ) และถูกจัดการที่บรรทัด guard if (!mounted || added == null) return; ในเมธอดที่เรียก await Navigator.push<Book> ของ HomeScreen (lib/screens/home_screen.dart:<บรรทัดจริง>) ทำให้ return ออกทันทีโดยไม่เรียก setState หรือเพิ่มลง _books

- ทำไมต้องตรวจ mounted หลัง await: ระหว่างที่รอ await Navigator.push เสร็จ ผู้ใช้อาจออกจากหน้าหรือ State ของ HomeScreen อาจถูกถอดออกจาก widget tree และถูก dispose() ไปแล้ว การเช็ก mounted ก่อนจึงช่วยกันไม่ให้เรียก setState บน State ที่ถูกทำลายไปแล้ว (ซึ่งทำให้เกิด error/crash)

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (ไฟล์:บรรทัด): ส่งออบเจกต์ `Book` ของแถวที่ถูกแตะผ่าน constructor `DetailScreen(book: book)` ใน `Navigator.push` (`lib/screens/home_screen.dart:<บรรทัด>`)
- DetailScreen ส่งอะไรกลับ (ไฟล์:บรรทัด): ส่งค่า `bool` (`true`) กลับมายัง `HomeScreen` ผ่าน `Navigator.pop(context, true)` เมื่อกดปุ่ม "อ่านจบแล้ว" (`lib/screens/detail_screen.dart:<บรรทัด>`)
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen:อยู่ที่ `State` ของ `HomeScreen` (Single Source of Truth) เพราะ `HomeScreen` เป็นผู้แสดงรายการและนับจำนวนเล่ม ส่วน `AddScreen` มีอายุสั้นเฉพาะช่วงเพิ่มหนังสือ จึงควรทำหน้าที่รับ input แล้วคืน `Book` กลับไปให้เจ้าของลิสต์จัดการ
- controller ถูก dispose ที่ไหน (ไฟล์:บรรทัด): ในเมธอด `dispose()` ของ `_AddScreenState` (`lib/screens/add_screen.dart:<บรรทัดเริ่ม>-<บรรทัดจบ>`)

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: gemini ครับ ช่วยร่างโครงหน้าจอ `HomeScreen`, `AddScreen`, `DetailScreen`,
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ: ตรวจสอบชื่อฟิลด์และ constructor ของ `Book` ใน starter, ใส่เลขบรรทัดจริง (`ไฟล์:บรรทัด`) และค่า `minTitle` / `maxPages` จากโค้ดที่ส่งเอง, ทดสอบรันและแคปภาพทั้ง 4 รูปเอง รวมถึงปรับภาษาให้ตรงกับโค้ดจริง 
