# 📡 APPLEBRATE API SPECIFICATION

This document outlines all the REST API endpoints your backend will build over 12 weeks.

**Status:** Complete specification - implementation happens Week 2-9

---

## 🔐 Authentication Endpoints (Week 2)

### POST `/api/auth/register`
Register a new user

**Request:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123",
  "name": "John Doe"
}
```

**Response (200):**
```json
{
  "id": "uuid-123",
  "email": "user@example.com",
  "name": "John Doe",
  "token": "jwt-token-here"
}
```

### POST `/api/auth/login`
Login existing user

**Request:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123"
}
```

**Response (200):**
```json
{
  "token": "jwt-token-here",
  "user": { "id": "uuid-123", "email": "user@example.com" }
}
```

### POST `/api/auth/refresh`
Refresh JWT token

**Request:**
```json
{
  "token": "old-jwt-token"
}
```

**Response (200):**
```json
{
  "token": "new-jwt-token"
}
```

---

## 👤 User Endpoints (Week 2-3)

### GET `/api/users/:id`
Get user profile (requires auth)

**Response (200):**
```json
{
  "id": "uuid-123",
  "email": "user@example.com",
  "name": "John Doe",
  "age": 35,
  "fitness_level": "beginner",
  "goals": ["weight_loss", "flexibility"],
  "created_at": "2026-05-27T00:00:00Z"
}
```

### PUT `/api/users/:id`
Update user profile

**Request:**
```json
{
  "name": "John Doe",
  "age": 35,
  "fitness_level": "intermediate",
  "goals": ["weight_loss", "strength"]
}
```

**Response (200):**
```json
{
  "id": "uuid-123",
  "...": "updated user object"
}
```

### GET `/api/users/:id/stats`
Get all-time user statistics

**Response (200):**
```json
{
  "total_videos_completed": 145,
  "total_routines_completed": 32,
  "current_streak": 7,
  "longest_streak": 45,
  "total_minutes_exercised": 2340,
  "premium_user": true
}
```

---

## 🎥 Video Endpoints (Week 4)

### GET `/api/videos`
Get all videos with metadata

**Query Parameters:**
- `category`: Filter by category (stretching, relaxation, exercise, mindfulness)
- `limit`: Number of results (default 20)
- `offset`: Pagination offset (default 0)

**Response (200):**
```json
{
  "videos": [
    {
      "id": "video-123",
      "title": "Cat-Cow Stretch",
      "description": "Gentle stretching exercise",
      "category": "stretching",
      "duration_seconds": 300,
      "cloudinary_url": "https://res.cloudinary.com/...",
      "intensity_level": 2,
      "thumbnail_url": "https://..."
    }
    // ... 19 more videos
  ],
  "total": 17,
  "limit": 20,
  "offset": 0
}
```

### GET `/api/videos/:id`
Get single video details

**Response (200):**
```json
{
  "id": "video-123",
  "title": "Cat-Cow Stretch",
  "description": "Gentle stretching exercise",
  "category": "stretching",
  "duration_seconds": 300,
  "cloudinary_url": "https://res.cloudinary.com/...",
  "intensity_level": 2,
  "thumbnail_url": "https://...",
  "completed_by_user": false
}
```

### POST `/api/users/:id/completed-videos`
Mark a video as completed

**Request:**
```json
{
  "video_id": "video-123",
  "watched_duration_seconds": 300
}
```

**Response (200):**
```json
{
  "id": "completion-uuid",
  "user_id": "uuid-123",
  "video_id": "video-123",
  "completed_at": "2026-05-27T10:30:00Z"
}
```

### GET `/api/users/:id/completed-videos`
Get user's completed videos

**Response (200):**
```json
{
  "completed_videos": [
    {
      "video_id": "video-123",
      "title": "Cat-Cow Stretch",
      "completed_at": "2026-05-27T10:30:00Z",
      "watched_duration_seconds": 300
    }
    // ... more videos
  ],
  "total_completed": 45
}
```

---

## 📋 Routine Endpoints (Week 5)

### POST `/api/users/:id/routines`
Create a new daily routine

**Request:**
```json
{
  "name": "Morning Wellness",
  "video_ids": ["video-123", "video-456", "video-789"]
}
```

**Response (200):**
```json
{
  "id": "routine-uuid",
  "user_id": "uuid-123",
  "name": "Morning Wellness",
  "video_ids": ["video-123", "video-456", "video-789"],
  "estimated_duration_seconds": 900,
  "created_at": "2026-05-27T00:00:00Z"
}
```

### GET `/api/users/:id/routines`
Get all user routines

**Response (200):**
```json
{
  "routines": [
    {
      "id": "routine-123",
      "name": "Morning Wellness",
      "video_ids": ["video-123", "video-456"],
      "estimated_duration_seconds": 600,
      "completed_today": false
    }
    // ... more routines
  ]
}
```

### PUT `/api/users/:id/routines/:routine_id`
Update a routine

**Request:**
```json
{
  "name": "Updated Morning Wellness",
  "video_ids": ["video-123", "video-456", "video-999"]
}
```

**Response (200):**
```json
{
  "id": "routine-uuid",
  "name": "Updated Morning Wellness",
  "...": "updated routine"
}
```

### POST `/api/users/:id/routines/:routine_id/complete`
Mark routine as completed for today

**Response (200):**
```json
{
  "routine_id": "routine-uuid",
  "user_id": "uuid-123",
  "completed_date": "2026-05-27",
  "completed_at": "2026-05-27T10:30:00Z"
}
```

---

## 🔥 Streak Endpoints (Week 6)

### GET `/api/users/:id/streaks`
Get streak information

**Response (200):**
```json
{
  "current_streak": 7,
  "longest_streak": 45,
  "last_completed_date": "2026-05-27",
  "next_milestone": 10,
  "days_until_milestone": 3,
  "updated_at": "2026-05-27T23:00:00Z"
}
```

### POST `/api/users/:id/streaks/check`
Calculate and return current streak

**Response (200):**
```json
{
  "current_streak": 7,
  "is_active": true,
  "broken_streak": false
}
```

### GET `/api/users/:id/achievements`
Get unlocked achievements/badges

**Response (200):**
```json
{
  "achievements": [
    {
      "id": "achievement-123",
      "badge_type": "7day_streak",
      "label": "7-Day Streak",
      "icon_url": "https://...",
      "unlocked_at": "2026-05-21T00:00:00Z"
    },
    {
      "badge_type": "30day_streak",
      "label": "30-Day Streak",
      "unlocked_at": "2026-04-27T00:00:00Z"
    }
    // ... more badges
  ]
}
```

---

## 💬 Chat/AI Endpoints (Week 7)

### POST `/api/chat`
Send message to AI coach

**Request:**
```json
{
  "message": "I'm feeling tired today, should I still work out?"
}
```

**Response (200):**
```json
{
  "id": "message-uuid",
  "user_message": "I'm feeling tired today, should I still work out?",
  "ai_response": "Listen to your body! If you're tired, try a gentle stretching routine instead of high-intensity exercise. Consistency is more important than intensity.",
  "created_at": "2026-05-27T10:30:00Z"
}
```

### GET `/api/chat/history/:user_id`
Get conversation history

**Query Parameters:**
- `limit`: Last N messages (default 50)

**Response (200):**
```json
{
  "messages": [
    {
      "id": "msg-123",
      "role": "user",
      "content": "How should I warm up before exercise?",
      "created_at": "2026-05-27T09:00:00Z"
    },
    {
      "id": "msg-124",
      "role": "assistant",
      "content": "Great question! A proper warm-up...",
      "created_at": "2026-05-27T09:00:05Z"
    }
    // ... more messages
  ],
  "total": 25
}
```

---

## 💳 Subscription Endpoints (Week 8)

### GET `/api/users/:id/subscription`
Get user subscription status

**Response (200):**
```json
{
  "subscription_type": "premium",
  "is_active": true,
  "started_at": "2026-05-01T00:00:00Z",
  "expires_at": "2026-06-01T00:00:00Z",
  "auto_renews": true,
  "price": 4.99,
  "currency": "USD"
}
```

Or if free:
```json
{
  "subscription_type": "free",
  "is_active": true,
  "started_at": "2026-05-27T00:00:00Z",
  "expires_at": null,
  "upgrade_available": true
}
```

### POST `/api/webhooks/revenucat`
Webhook endpoint for RevenueCat (handles purchases)

**Triggered by RevenueCat automatically**
- Updates subscription status
- Grants premium features
- Handles renewals

---

## 📊 Analytics Endpoints (Week 11-12)

### GET `/api/users/:id/dashboard`
Complete dashboard data

**Response (200):**
```json
{
  "user": { "name": "John Doe", "streak": 7 },
  "today": {
    "routine": { "name": "Morning Wellness", "completed": true },
    "videos_completed": 3,
    "total_minutes": 45
  },
  "this_week": {
    "routines_completed": 6,
    "videos_completed": 18,
    "total_minutes": 270
  },
  "this_month": {
    "routines_completed": 24,
    "videos_completed": 72,
    "total_minutes": 1080
  },
  "achievements_unlocked": ["7day_streak", "50_videos"]
}
```

---

## 🔒 Authentication

**All endpoints (except `/auth/*`) require JWT token in header:**

```
Authorization: Bearer <jwt-token>
```

**Example:**
```
GET /api/users/uuid-123
Authorization: Bearer eyJhbGciOiJIUzI1NiIs...
```

---

## ❌ Error Responses

All errors return consistent format:

**400 Bad Request:**
```json
{
  "error": "Invalid input",
  "message": "Email is required",
  "code": "VALIDATION_ERROR"
}
```

**401 Unauthorized:**
```json
{
  "error": "Unauthorized",
  "message": "Invalid or expired token",
  "code": "AUTH_ERROR"
}
```

**404 Not Found:**
```json
{
  "error": "Not found",
  "message": "User with id xyz not found",
  "code": "NOT_FOUND"
}
```

**500 Internal Server Error:**
```json
{
  "error": "Internal server error",
  "message": "Database connection failed",
  "code": "SERVER_ERROR"
}
```

---

## 📈 Rate Limiting (Future)

Each user limited to:
- 100 API requests per minute
- 10,000 requests per day

Exceeding limits returns `429 Too Many Requests`

---

## 🔄 Pagination

For endpoints returning lists (videos, routines, etc.):

**Query Parameters:**
- `limit`: Results per page (default 20, max 100)
- `offset`: Skip N results (default 0)

**Response includes:**
```json
{
  "data": [...],
  "total": 150,
  "limit": 20,
  "offset": 0,
  "next_offset": 20
}
```

---

## ✅ Implementation Schedule

| Week | Endpoints | Status |
|------|-----------|--------|
| Week 2 | Auth + User | 🔜 To build |
| Week 4 | Videos | 🔜 To build |
| Week 5 | Routines | 🔜 To build |
| Week 6 | Streaks + Achievements | 🔜 To build |
| Week 7 | Chat/AI | 🔜 To build |
| Week 8 | Subscriptions | 🔜 To build |
| Week 11 | Analytics/Dashboard | 🔜 To build |

---

**This specification is your "blueprint" for building the backend.**

Each week, you'll implement the corresponding endpoints.

See you in Week 2! 🚀
