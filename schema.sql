-- ============================================
-- APPLEBRATE DATABASE SCHEMA
-- ============================================
-- Run this file to set up your PostgreSQL database
-- Command: psql -U postgres -d applebrate_db -f schema.sql

-- ============================================
-- USERS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  name VARCHAR(255),
  age INTEGER,
  fitness_level VARCHAR(50), -- 'beginner', 'intermediate', 'advanced'
  goals TEXT[], -- Array of user goals
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- VIDEOS TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS videos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(255) NOT NULL,
  description TEXT,
  category VARCHAR(100), -- 'stretching', 'relaxation', 'exercise', 'mindfulness'
  duration_seconds INTEGER,
  cloudinary_url VARCHAR(500) NOT NULL,
  thumbnail_url VARCHAR(500),
  intensity_level INTEGER, -- 1-10 scale
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- USER COMPLETED VIDEOS (Progress Tracking)
-- ============================================
CREATE TABLE IF NOT EXISTS user_completed_videos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  video_id UUID NOT NULL REFERENCES videos(id) ON DELETE CASCADE,
  completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  watched_duration_seconds INTEGER, -- How much they watched
  UNIQUE(user_id, video_id, completed_at)
);

-- ============================================
-- DAILY ROUTINES
-- ============================================
CREATE TABLE IF NOT EXISTS routines (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name VARCHAR(255),
  video_ids UUID[], -- Array of video IDs in order
  estimated_duration_seconds INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- COMPLETED ROUTINES (Streak Tracking)
-- ============================================
CREATE TABLE IF NOT EXISTS completed_routines (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  routine_id UUID NOT NULL REFERENCES routines(id) ON DELETE CASCADE,
  completed_date DATE NOT NULL,
  completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, routine_id, completed_date)
);

-- ============================================
-- USER STREAKS
-- ============================================
CREATE TABLE IF NOT EXISTS streaks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  current_streak INTEGER DEFAULT 0,
  longest_streak INTEGER DEFAULT 0,
  last_completed_date DATE,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- CHAT HISTORY (AI Coach Conversations)
-- ============================================
CREATE TABLE IF NOT EXISTS chat_messages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  role VARCHAR(20), -- 'user' or 'assistant'
  content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- SUBSCRIPTIONS
-- ============================================
CREATE TABLE IF NOT EXISTS subscriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL UNIQUE REFERENCES users(id) ON DELETE CASCADE,
  subscription_type VARCHAR(50), -- 'free', 'premium'
  is_active BOOLEAN DEFAULT FALSE,
  started_at TIMESTAMP,
  expires_at TIMESTAMP,
  revenue_cat_id VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- ACHIEVEMENTS/BADGES
-- ============================================
CREATE TABLE IF NOT EXISTS achievements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  badge_type VARCHAR(100), -- '7day_streak', '30day_streak', '100_videos', etc.
  unlocked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, badge_type)
);

-- ============================================
-- INDEXES (For performance)
-- ============================================
CREATE INDEX IF NOT EXISTS idx_user_completed_videos_user_id ON user_completed_videos(user_id);
CREATE INDEX IF NOT EXISTS idx_user_completed_videos_video_id ON user_completed_videos(video_id);
CREATE INDEX IF NOT EXISTS idx_routines_user_id ON routines(user_id);
CREATE INDEX IF NOT EXISTS idx_completed_routines_user_id ON completed_routines(user_id);
CREATE INDEX IF NOT EXISTS idx_completed_routines_date ON completed_routines(completed_date);
CREATE INDEX IF NOT EXISTS idx_streaks_user_id ON streaks(user_id);
CREATE INDEX IF NOT EXISTS idx_chat_messages_user_id ON chat_messages(user_id);
CREATE INDEX IF NOT EXISTS idx_subscriptions_user_id ON subscriptions(user_id);
CREATE INDEX IF NOT EXISTS idx_achievements_user_id ON achievements(user_id);

-- ============================================
-- SAMPLE DATA (For testing)
-- ============================================

-- Insert sample videos (your 17 video clips)
INSERT INTO videos (title, description, category, duration_seconds, cloudinary_url, intensity_level) VALUES
('Cat-Cow Stretch', 'Gentle stretching exercise for flexibility', 'stretching', 300, 'https://example.com/cat-cow.mp4', 2),
('Body Scan Relaxation', 'Full body relaxation meditation', 'relaxation', 600, 'https://example.com/body-scan.mp4', 1),
('Box Breathing', 'Calming breathing exercise', 'mindfulness', 180, 'https://example.com/box-breathing.mp4', 1),
('Gentle Morning Stroll', 'Easy morning walk routine', 'exercise', 900, 'https://example.com/morning-stroll.mp4', 2),
('Neck Stretch', 'Neck tension relief', 'stretching', 300, 'https://example.com/neck-stretch.mp4', 1),
('Seated Arm Circles', 'Shoulder mobility work', 'stretching', 240, 'https://example.com/arm-circles.mp4', 1),
('Seated Forward Fold', 'Hamstring and back stretch', 'stretching', 300, 'https://example.com/forward-fold.mp4', 2),
('Seated Leg Lifts', 'Leg strengthening exercise', 'exercise', 300, 'https://example.com/leg-lifts.mp4', 3),
('Seated Torso Twist', 'Core and spinal mobility', 'stretching', 240, 'https://example.com/torso-twist.mp4', 2),
('Side Steps', 'Lateral movement exercise', 'exercise', 300, 'https://example.com/side-steps.mp4', 2),
('Mindful Meditation', 'Guided mindfulness session', 'mindfulness', 600, 'https://example.com/mindful.mp4', 1),
('Relaxation Breath', 'Progressive relaxation technique', 'relaxation', 400, 'https://example.com/relaxation-breath.mp4', 1),
('Push Exercise', 'Upper body strengthening', 'exercise', 300, 'https://example.com/push.mp4', 3),
('Exercise Routine 1', 'Full body beginner workout', 'exercise', 1200, 'https://example.com/exercise1.mp4', 2),
('Exercise Routine 2', 'Intermediate workout', 'exercise', 1500, 'https://example.com/exercise2.mp4', 3),
('Exercise Routine 3', 'Advanced workout challenge', 'exercise', 1800, 'https://example.com/exercise3.mp4', 4),
('General Exercise', 'Mixed exercise routine', 'exercise', 900, 'https://example.com/exercise.mp4', 2)
ON CONFLICT DO NOTHING;

-- ============================================
-- MIGRATIONS TRACKING (Optional - for future use)
-- ============================================
CREATE TABLE IF NOT EXISTS migrations (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert initial migration
INSERT INTO migrations (name) VALUES ('001_initial_schema')
ON CONFLICT DO NOTHING;

-- ============================================
-- DONE!
-- ============================================
-- Run this file with: psql -U postgres -d applebrate_db -f schema.sql
-- Then verify: \dt (to list all tables)
