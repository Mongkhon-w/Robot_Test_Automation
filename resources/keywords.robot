*** Settings ***
Library    SeleniumLibrary
Resource   variables.robot
Resource   locators.robot

*** Keywords ***
# ==========================================
# หมวดหมู่: หน้า Login
# ==========================================
Open Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Title Should Be    MoneyFlow - Login    # เปลี่ยนชื่อ Title ให้ตรงกับเว็บจำลอง

Input User Credentials
    [Arguments]    ${user}    ${pass}
    Input Text     ${TXT_USERNAME}    ${user}
    Input Text     ${TXT_PASSWORD}    ${pass}

Click Login Button
    Click Element  ${BTN_LOGIN}

Verify Login Error Message
    Wait Until Element Is Visible    ${MSG_ERROR}    timeout=5s
    Element Text Should Be           ${MSG_ERROR}    Username หรือ Password ไม่ถูกต้อง

# ==========================================
# หมวดหมู่: หน้า Dashboard (MoneyFlow)
# ==========================================
Verify Dashboard Page Is Open
    Wait Until Page Contains    Financial Dashboard    timeout=5s
    Title Should Be             MoneyFlow - Dashboard

Click Export JSON Button
    Click Element  ${BTN_EXPORT}

Verify JSON Output Is Displayed
    Wait Until Element Is Visible    ${TXT_JSON_OUT}    timeout=5s
    # ตรวจสอบว่ามีการแสดงรูปแบบ JSON และมีข้อมูล Transaction อยู่จริง
    Element Should Contain           ${TXT_JSON_OUT}    "id": "T001"
    Element Should Contain           ${TXT_JSON_OUT}    "category": "Income"

Click Logout Button
    Click Element  ${BTN_LOGOUT}
    Wait Until Page Contains    MoneyFlow Login    timeout=5s