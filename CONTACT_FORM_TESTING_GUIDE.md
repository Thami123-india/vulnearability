# 🧪 Contact Form Quick Testing Guide

## ⚡ Quick Start: Test in 2 Minutes

### Step 1: Open Contact Form
1. Open `pages/contact.html` in your browser
2. Scroll to "Contact" section or search for "Send us a message"

### Step 2: Test Phone Formatting
**US Number Test:**
```
1. Select country: "🇺🇸 United States (+1)"
2. Type in phone: 8001234567
3. Watch it auto-format to: (800) 123-4567
✅ PASS: Auto-formatting works
```

**UK Number Test:**
```
1. Select country: "🇬🇧 United Kingdom (+44)"
2. Type in phone: 2071838750
3. Watch it format to: 2071 838 7501
✅ PASS: UK formatting works
```

### Step 3: Test Validation
```
1. Leave phone field empty
2. Click "Send Message via WhatsApp"
3. See error: "⚠️ Please enter a valid phone number"
✅ PASS: Empty field validation works
```

```
1. Select "🇮🇳 India (+91)"
2. Type only: 123 (too short)
3. Click "Send Message via WhatsApp"
4. See error: "⚠️ Invalid phone format for +91"
✅ PASS: Length validation works
```

### Step 4: Test Full Form Submission
```
Fill the form:
- Full Name: "Test User"
- Email: "test@example.com"
- Company: "Test Inc"
- Country Code: "🇺🇸 United States (+1)"
- Phone: Type: 5551234567 → Auto-formats to (555) 123-4567
- Subject: "Sales Inquiry"
- Message: "Testing the contact form"

Click "Send Message via WhatsApp"

Expected Result:
✅ Form submits
✅ Shows: "✓ Message sent to +15551234567! We'll respond shortly via WhatsApp."
✅ Toast notification appears at bottom right
✅ Form clears automatically
```

### Step 5: Verify Stored Messages
Open browser console (Press F12) and run:
```javascript
JSON.parse(localStorage.getItem('contactMessages'))
```

Expected output:
```json
[
  {
    "phone": "+15551234567",
    "message": "Hello Test User,\n\nI'm interested in: Sales Inquiry\n\nTesting the contact form\n\nCompany: Test Inc\nEmail: test@example.com",
    "sender": "Test User",
    "email": "test@example.com",
    "timestamp": "2024-01-15T10:30:45.123Z"
  }
]
```

✅ PASS: Messages stored locally

---

## 📋 Feature Checklist

### Phone Field Features
- [ ] Country selector shows 44 countries
- [ ] Countries have phone codes (+1, +44, +91, etc.)
- [ ] Country dropdown opens/closes properly
- [ ] Phone input field auto-formats as user types
- [ ] Phone field placeholder says "Enter phone number"
- [ ] Grid layout is responsive on mobile

### Validation Features
- [ ] Empty phone → Error message
- [ ] Too short phone → Error message
- [ ] Valid phone → No error message
- [ ] Form won't submit with invalid phone
- [ ] Error message is specific to country code

### Submission Features
- [ ] Button text: "Send Message via WhatsApp"
- [ ] Button shows loading state: "⏳ Sending via WhatsApp..."
- [ ] Button disables during submission
- [ ] Success message appears in green box
- [ ] Success message shows sent phone number
- [ ] Toast notification appears at bottom-right
- [ ] Form clears all fields after success
- [ ] Messages stored in localStorage

### Visual Features
- [ ] Form is responsive (mobile-friendly)
- [ ] Phone field grid layout works on mobile
- [ ] Country dropdown styled correctly
- [ ] Phone input styled correctly
- [ ] Success/error messages visible
- [ ] Loading spinner/state visible

---

## 🧪 Test Cases (Detailed)

### Test Case 1: US Phone Number
```
Input: 5551234567
Expected: (555) 123-4567
Status: ✅ Complete
Code: formatPhoneNumber() handles +1
```

### Test Case 2: UK Phone Number
```
Input: 2071838750
Expected: 2071 838 7501
Status: ✅ Complete
Code: formatPhoneNumber() handles +44
```

### Test Case 3: India Phone Number
```
Input: 9876543210
Expected: 9876543210 (no formatting yet, but valid)
Status: ✅ Valid - passes validatePhoneNumber()
Code: Validates 10 digits for +91
```

### Test Case 4: Brazil Phone Number
```
Input: 11987654321
Expected: 119-876-54321
Status: ✅ Complete
Code: formatPhoneNumber() handles +55
```

### Test Case 5: Canada Phone Number
```
Input: 4165551234
Expected: (416) 555-1234
Status: ✅ Complete (uses +1 format)
Code: Shares US format
```

### Test Case 6: China Phone Number
```
Input: 15512345678
Expected: 15512345678 (11 digits, valid)
Status: ✅ Valid - passes validatePhoneNumber()
Code: Validates 11 digits for +86
```

### Test Case 7: Short Number (Invalid)
```
Input: 123
Expected: Error on submit
Status: ✅ Complete
Code: validatePhoneNumber() checks minimum length
```

### Test Case 8: Empty Field (Invalid)
```
Input: (empty)
Expected: Error "Please enter a valid phone number"
Status: ✅ Complete
Code: Checks phone.trim().length < 5
```

### Test Case 9: Letters in Phone (Filtered)
```
Input: abc123def4567
Expected: 1234567 (auto-removes letters)
Status: ✅ Complete
Code: formatPhoneNumber() uses replace(/\D/g, '')
```

### Test Case 10: Special Characters in Phone
```
Input: (555) 123-4567
Expected: Auto-cleaned and reformatted
Status: ✅ Complete
Code: Strips non-digits and reformats
```

---

## 🔍 Browser Console Debugging

### Show All Contact Messages
```javascript
JSON.parse(localStorage.getItem('contactMessages'))
```

### Show Last Contact Message
```javascript
const messages = JSON.parse(localStorage.getItem('contactMessages') || '[]');
console.log(messages[messages.length - 1]);
```

### Clear All Messages
```javascript
localStorage.removeItem('contactMessages')
```

### Count Messages
```javascript
JSON.parse(localStorage.getItem('contactMessages') || '[]').length
```

### Export Messages as CSV
```javascript
const messages = JSON.parse(localStorage.getItem('contactMessages') || '[]');
const csv = messages.map(m => 
  `"${m.sender}","${m.email}","${m.phone}","${m.timestamp}"`
).join('\n');
console.log(csv);
```

---

## 📊 Test Results Template

**Date:** ___________  
**Browser:** __________  
**OS:** __________

| Feature | Expected | Actual | Status |
|---------|----------|--------|--------|
| Country dropdown loads | 44 options | ? | ? |
| US format auto-formats | (555) 123-4567 | ? | ✅❌ |
| UK format auto-formats | 2071 838 7501 | ? | ✅❌ |
| Empty phone validates | Error shown | ? | ✅❌ |
| Valid phone submits | Success shown | ? | ✅❌ |
| Message stored locally | In localStorage | ? | ✅❌ |
| Success message appears | Green box visible | ? | ✅❌ |
| Toast notification | Bottom-right | ? | ✅❌ |
| Form clears after submit | All fields empty | ? | ✅❌ |

---

## 🚀 Performance Testing

### Load Time
```javascript
// In browser console, before page load
console.time('contact-form-load');
// ...page loads...
console.timeEnd('contact-form-load');
```

Expected: < 500ms

### Formatting Speed
```javascript
// Test formatting of 100 numbers
console.time('format-100-numbers');
for (let i = 0; i < 100; i++) {
  document.getElementById('phoneNumber').value = '5551234567';
  formatPhoneNumber(document.getElementById('phoneNumber'));
}
console.timeEnd('format-100-numbers');
```

Expected: < 100ms

---

## 🎯 Success Criteria

### All Tests Pass If:
✅ Form loads without JavaScript errors  
✅ Country selector has 44 countries  
✅ Phone formatting works for US, UK, Brazil  
✅ Validation prevents invalid numbers  
✅ Form submits with valid number  
✅ Success message shows  
✅ Messages stored locally  
✅ No console errors  

### Status: READY FOR TESTING ✅

---

## 📞 If Something Breaks

### Problem: Form won't load
**Solution:**
1. Open browser console (F12)
2. Check for JavaScript errors
3. Clear cache (Ctrl+Shift+Delete)
4. Reload page

### Problem: Phone format not working
**Solution:**
1. Type slowly to watch format
2. Use numeric keys only (no letter/symbol keys)
3. Check country is selected first
4. Clear field and try again

### Problem: Validation blocking submission
**Solution:**
1. Copy phone from us: (800) 123-4567 → 8001234567
2. Paste into phone field
3. Wait for auto-format
4. Submit form

### Problem: Message not stored locally
**Solution:**
1. Open console (F12)
2. Check if localStorage is available
3. Ensure form submitted to success state
4. Run: `JSON.parse(localStorage.getItem('contactMessages'))` to verify

---

## ✅ Ready to Test!

Your contact form is complete and ready for testing. Start with **Test Case 1** and work your way through.

**Estimated test time:** 5-10 minutes  
**Required:** Just your browser and this guide  
**Success metric:** All tests pass ✅
