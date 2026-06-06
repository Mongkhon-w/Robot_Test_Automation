*** Settings ***
Resource          ../resources/keywords.robot
Test Teardown     Close Browser

*** Test Cases ***
Test Valid Login And Export JSON Functionality
    [Documentation]    ทดสอบการล็อกอินที่ถูกต้อง และตรวจสอบระบบ Export ข้อมูลการเงินเป็น JSON
    
    # 1. เข้าสู่ระบบ
    Open Login Page
    Input User Credentials    admin    admin123
    Click Login Button
    
    # 2. ตรวจสอบว่าเข้าหน้า Dashboard สำเร็จ
    Verify Dashboard Page Is Open
    
    # 3. ทดสอบกดปุ่ม Export JSON และตรวจสอบข้อมูล
    Click Export JSON Button
    Verify JSON Output Is Displayed
    
    # 4. ทดสอบออกจากระบบ
    Click Logout Button