# Bitkub assignment

A simple Flutter application that demonstrates **basic authentication**, **session handling**, and **state management with Cubit (Bloc)**.  
---

## 🚀 Features

### 🧾 1. Sign In Screen
- Inputs: **Phone Number** and **Password**
- Login succeeds only when:
    Phone Number: 123456789
    Password: password
    - On success → navigates to Home Screen.

---

### 🪪 2. Sign Up Screen (4 Steps)
1. Enter Phone Number  
2. Enter OTP (mocked: `1234`)  
3. Set Password  
4. On success → navigates to Home Screen with an active session

---

### 🏠 3. Home Screen
- Displays:
- Phone Number
- First Name 
- Last Name
- Includes a **Logout** button to clear the session and navigate back to Sign In.

---

### 🔄 4. Session Handling
- Uses **SharedPreferences** for session persistence.
- Once logged in, the user remains logged in until they explicitly log out.
- On app restart:
- If session is active → navigate directly to Home
- If not → show Sign In

---

## Get Started 🚀

- Clone this project

```bash 
    flutter pub get 
```

- Run 

```bash
    flutter run
```

- Test 

```bash
    flutter test
```

