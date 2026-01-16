# 📱 Pokédex Flutter App

> ⚠️ **โปรเจกต์นี้จัดทำขึ้นเพื่อการศึกษาในรายวิชาเท่านั้น**
> ใช้ข้อมูลจาก [PokeAPI](https://pokeapi.co/) เพื่อการเรียนรู้การพัฒนาแอปพลิเคชันด้วย Flutter

---

## 📌 เกี่ยวกับโปรเจกต์ (About the Project)

Pokédex Flutter App เป็นแอปพลิเคชันตัวอย่างสำหรับการศึกษา
พัฒนาด้วย **Flutter** โดยสามารถแสดงข้อมูลโปเกมอนจาก PokeAPI
รองรับการแสดงผลบน **Android Emulator / Mobile Device**

โปรเจกต์นี้เน้นการเรียนรู้:

* การดึงข้อมูลจาก REST API
* การจัดการ State
* การออกแบบ UI สำหรับมือถือ
* Animation ด้วย Hero Widget

---

## ✨ ฟีเจอร์หลัก (Features)

### 1️⃣ โหลดข้อมูลเพิ่มเติม (Load More)

* หน้าแรกสามารถโหลดรายการโปเกมอนได้จำนวนมาก
* ดึงข้อมูลจาก PokeAPI แบบ Dynamic

### 2️⃣ แสดงรายการโปเกมอน

* แสดง **ชื่อ (Name)**
* แสดง **รูปภาพ (Sprite Image)**
* แสดง **หมายเลขโปเกมอน (Pokédex ID)**

### 3️⃣ สลับรูปแบบการแสดงผล

* รองรับการแสดงผลแบบ

  * 📃 **List View**
  * 🟦 **Grid View**
* ผู้ใช้สามารถสลับรูปแบบได้จากปุ่มบน AppBar

### 4️⃣ หน้ารายละเอียดโปเกมอน (Detail Page)

แสดงข้อมูลของโปเกมอนอย่างครบถ้วน ได้แก่

* รูปภาพขนาดใหญ่
* คำอธิบาย (Species / Flavor Text)
* ประเภท (Types)
* ความสามารถ (Abilities)
* ค่าสถานะ (Stats)
* ท่าโจมตี (Moves)

### 5️⃣ Animation ด้วย Hero Widget

* ใช้ **Hero Animation** ระหว่าง

  * หน้ารายการ → หน้ารายละเอียด
* ช่วยเพิ่มความลื่นไหลและประสบการณ์ผู้ใช้ (UX)

---

## 🛠 เทคโนโลยีที่ใช้ (Tech Stack)

* **Flutter** (Framework)
* **Dart** (Programming Language)
* **PokeAPI** (REST API)
* **Android Emulator** / Android Device

---

## ▶️ วิธีการรันโปรเจกต์ (How to Run)

### 1. ตรวจสอบอุปกรณ์

```bash
flutter devices
```

### 2. ติดตั้ง Dependency

```bash
flutter pub get
```

### 3. รันแอปบน Emulator

```bash
flutter run
```

---

## 📂 โครงสร้างไฟล์ (Project Structure)

```
lib/
 └── main.dart   # รวม UI + Logic ทั้งหมดในไฟล์เดียว
```

> หมายเหตุ: โปรเจกต์นี้ออกแบบให้เข้าใจง่าย เหมาะสำหรับผู้เริ่มต้น

---

## 📚 แหล่งข้อมูลอ้างอิง (References)

* PokeAPI: [https://pokeapi.co/](https://pokeapi.co/)
* Flutter Documentation: [https://docs.flutter.dev/](https://docs.flutter.dev/)

---

## 👨‍🎓 วัตถุประสงค์ทางการศึกษา

* ใช้เพื่อการเรียนรู้และฝึกฝนการพัฒนา Mobile Application
* ไม่ใช้เพื่อการค้า
* ข้อมูลทั้งหมดเป็นของเจ้าของ API เดิม

---

## 📜 License

This project is for **educational purposes only**.
All Pokémon data and images belong to their respective owners.

---

✨ หากต้องการนำไปต่อยอด เช่น เพิ่ม Search, Pagination, หรือปรับ UI สามารถพัฒนาเพิ่มเติมได้ตามความเหมาะสม
