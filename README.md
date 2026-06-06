# 🚀 QA Automation Pipeline
ระบบทดสอบอัตโนมัติ (Automated Testing) ที่ทำงานร่วมกับฐานข้อมูล Time-series และหน้าจอ Dashboard แบบ Real-time ครอบคลุมตั้งแต่การรันเทสบน Local ไปจนถึง CI/CD Pipeline

## 🛠️ Required Tools
* Playwright - สำหรับรัน E2E Testing
* InfluxDB - ฐานข้อมูลสำหรับเก็บสถิติผลการเทส (Time-Series Database)
* Grafana - สำหรับสร้าง Dashboard แสดงผลข้อมูลระดับผู้บริหาร
* GitHub Actions - สำหรับทำ CI/CD Pipeline
* Docker - สำหรับจำลองเซิร์ฟเวอร์ InfluxDB และ Grafana

## 🏗️ Phase 1: Development Setup (การตั้งค่าโปรเจกต์)

### ติดตั้งโปรเจกต์และเครื่องมือ
```bash
# 1. สร้าง Virtual Environment ชื่อ venv
python -m venv venv

# 2. เปิดใช้งาน (Activate)
# สำหรับ Windows:
venv\Scripts\activate
# สำหรับ Mac/Linux:
source venv/bin/activate
```