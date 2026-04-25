# SMS/WhatsApp Integration Setup Guide

Your contact form now has **international phone number support** with 50+ countries and **WhatsApp/SMS messaging integration**. This guide will help you complete the setup.

## 📱 Current Status

✅ **Frontend Complete:**
- Country code selector with 50+ countries
- Phone number validation for international formats
- WhatsApp send button
- Message formatting

⏳ **Backend Task:** Configure SMS/WhatsApp API

---

## 🚀 Integration Options

### Option 1: Twilio (Recommended) - **Easiest**

**Why Twilio?**
- Free trial with $15 credit
- Supports SMS and WhatsApp
- Easy API integration
- No server required if using frontend API

**Steps:**

#### 1. Create Twilio Account
- Go to [twilio.com](https://www.twilio.com)
- Sign up for free account
- Verify your email

#### 2. Get Your Credentials
- Go to Twilio Console: https://www.twilio.com/console
- Copy your **Account SID** (looks like: `ACxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`)
- Copy your **Auth Token** (looks like: `your_auth_token_here`)
- Copy your **Phone Number** assigned to you (looks like: `+1234567890`)

#### 3. Option A: Backend Integration (Recommended)

**Create `/api/send-message` endpoint:**

**Python (FastAPI):**
```python
from fastapi import FastAPI
from twilio.rest import Client

app = FastAPI()

# Twilio credentials
ACCOUNT_SID = "your_account_sid"
AUTH_TOKEN = "your_auth_token"
TWILIO_PHONE = "+1234567890"  # Your Twilio number

client = Client(ACCOUNT_SID, AUTH_TOKEN)

@app.post("/api/send-message")
async def send_message(request: dict):
    phone = request.get("phone")
    message = request.get("message")
    sender_name = request.get("senderName")
    sender_email = request.get("senderEmail")
    
    try:
        # Send SMS
        sms = client.messages.create(
            body=message,
            from_=TWILIO_PHONE,
            to=phone
        )
        
        # Log to database
        # db.contact_messages.insert_one({
        #     "phone": phone,
        #     "message": message,
        #     "sender": sender_name,
        #     "email": sender_email,
        #     "twilio_sid": sms.sid,
        #     "timestamp": datetime.now()
        # })
        
        return {
            "success": True,
            "message_id": sms.sid,
            "status": sms.status
        }
    except Exception as e:
        return {
            "success": False,
            "error": str(e)
        }
```

**Node.js (Express):**
```javascript
const express = require('express');
const twilio = require('twilio');

const app = express();

const ACCOUNT_SID = 'your_account_sid';
const AUTH_TOKEN = 'your_auth_token';
const TWILIO_PHONE = '+1234567890';

const client = twilio(ACCOUNT_SID, AUTH_TOKEN);

app.post('/api/send-message', async (req, res) => {
  try {
    const { phone, message, senderName, senderEmail } = req.body;
    
    const sms = await client.messages.create({
      body: message,
      from: TWILIO_PHONE,
      to: phone
    });
    
    res.json({
      success: true,
      message_id: sms.sid,
      status: sms.status
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

app.listen(3000, () => console.log('Server running on port 3000'));
```

#### 4. Test the Integration

1. Open contact form in your browser
2. Fill in:
   - Name: "Test User"
   - Email: "test@example.com"
   - Country Code: Your country
   - Phone: Your actual phone number
   - Subject: "Test"
   - Message: "This is a test message"
3. Click "Send Message via WhatsApp"
4. Check your phone - you should receive an SMS!

---

### Option 2: WhatsApp Business API

For WhatsApp (not SMS), you can use WhatsApp Business API:

**Steps:**
1. Go to https://developers.facebook.com/
2. Create Business Account
3. Set up WhatsApp Business Account
4. Get API credentials
5. Update backend to use WhatsApp API instead

**Update code:**
```python
# Replace SMS with WhatsApp
message = client.messages.create(
    body=message,
    from_="whatsapp:+1234567890",  # WhatsApp format
    to=f"whatsapp:{phone}"
)
```

---

### Option 3: AWS SNS (Alternative)

**If using AWS:**

```python
import boto3

sns = boto3.client('sns', region_name='us-east-1')

def send_sms(phone, message):
    response = sns.publish(
        PhoneNumber=phone,
        Message=message
    )
    return response['MessageId']
```

---

## 🔐 Security Best Practices

1. **Store credentials in environment variables:**
   ```python
   import os
   TWILIO_ACCOUNT_SID = os.getenv('TWILIO_ACCOUNT_SID')
   TWILIO_AUTH_TOKEN = os.getenv('TWILIO_AUTH_TOKEN')
   ```

2. **Never expose API keys in frontend code**
   - Route all SMS requests through your backend
   - Hide credentials in `.env` file

3. **Add rate limiting:**
   ```python
   from slowapi import Limiter
   
   limiter = Limiter(key_func=get_remote_address)
   
   @app.post("/api/send-message")
   @limiter.limit("5/minute")
   async def send_message(request):
       # ...
   ```

4. **Validate phone numbers serverside:**
   ```python
   import phonenumbers
   
   def is_valid_phone(phone, country_code):
       try:
           number = phonenumbers.parse(phone, country_code)
           return phonenumbers.is_valid_number(number)
       except:
           return False
   ```

---

## 📊 Track Messages

The form stores messages locally in browser's localStorage as backup:

```javascript
// View stored messages (in browser console)
JSON.parse(localStorage.getItem('contactMessages'))

// Clear stored messages
localStorage.removeItem('contactMessages')
```

---

## ✅ HTML Form Features

Your contact form now includes:

**Country Selector:**
- 50+ countries with dialing codes
- Automatic phone formatting
- Real-time validation

**Countries Included:**
- 🇺🇸 United States (+1)
- 🇬🇧 United Kingdom (+44)
- 🇮🇳 India (+91)
- 🇨🇳 China (+86)
- 🇯🇵 Japan (+81)
- 🇩🇪 Germany (+49)
- 🇫🇷 France (+33)
- 🇮🇹 Italy (+39)
- 🇪🇸 Spain (+34)
- 🇦🇺 Australia (+61)
- 🇧🇷 Brazil (+55)
- 🇲🇽 Mexico (+52)
- ... and 38 more countries

**Phone Number Formatting:**
- US: `(123) 456-7890`
- UK: `1234 567 8901`
- Automatic formatting as user types

---

## 🔧 Implementation Checklist

- [ ] Choose SMS service (Twilio recommended)
- [ ] Create account and get API credentials
- [ ] Add credentials to environment variables
- [ ] Create `/api/send-message` backend endpoint
- [ ] Test with your own phone number
- [ ] Deploy to production
- [ ] Monitor message delivery

---

## 💰 Cost Estimates

**Twilio:**
- SMS: ~$0.0075 per message
- WhatsApp: ~$0.04 per message
- Free trial: $15 credit

**AWS SNS:**
- SMS: $0.00645 per message
- First 100 free per month

**WhatsApp Business API:**
- Varies by provider
- Generally $0.04-0.08 per message

---

## 🧪 Testing Checklist

**Test Cases:**
- [ ] US phone number: (800) 123-4567 → Full phone: +1 (800) 123-4567
- [ ] UK phone number: 2071838750 → Full phone: +44 2071838750
- [ ] India phone number: 9876543210 → Full phone: +91 9876543210
- [ ] Invalid format shows error message
- [ ] Form clears after successful send
- [ ] Toast notification appears
- [ ] Success message shows sent phone number

---

## 📝 Form Data Flow

```
User inputs name, email, phone, message
          ↓
Frontend validates phone format
          ↓
Frontend sends POST to /api/send-message
          ↓
Backend sends SMS via Twilio
          ↓
Twilio delivers SMS to phone
          ↓
Frontend shows success ✓
          ↓
Message stored in localStorage
```

---

## 🆘 Troubleshooting

**"Message sent but never received?"**
- Check Twilio account balance
- Verify phone number format
- Check country code is correct
- Confirm phone number includes country code

**"CORS error when sending?"**
- Route requests through your backend
- Never call Twilio API directly from frontend

**"Phone number validation failing?"**
- Ensure you selected correct country code
- Try removing spaces/dashes and re-entering
- Use minimal number (no +, no spaces)

---

## 📚 Next Steps

1. ✅ Frontend setup complete
2. ⏳ Setup Twilio account (free tier)
3. ⏳ Create backend `/api/send-message` endpoint
4. ⏳ Update environment variables
5. ⏳ Test with your phone number
6. ⏳ Deploy and monitor

Need help? Check the [Twilio docs](https://www.twilio.com/docs/sms) or [WhatsApp API docs](https://www.whatsapp.com/business/api).
