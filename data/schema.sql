CREATE TABLE events (
    event_id INTEGER PRIMARY KEY,
    user_id TEXT NOT NULL,
    event_name TEXT NOT NULL CHECK(event_name IN (
        'registration','onboarding_step_1_profile','onboarding_step_2_goals',
        'onboarding_complete','subscription_started','subscription_cancelled','workout_started')),
    event_timestamp TEXT NOT NULL,
    platform TEXT NOT NULL CHECK(platform IN ('ios','android','web')),
    properties TEXT NOT NULL CHECK(json_valid(properties))
);
CREATE INDEX idx_events_user_name_time ON events(user_id,event_name,event_timestamp);
CREATE INDEX idx_events_name_time ON events(event_name,event_timestamp);
CREATE TABLE feedback (
    feedback_id INTEGER PRIMARY KEY,
    user_id TEXT NOT NULL,
    feedback_date TEXT NOT NULL,
    channel TEXT NOT NULL CHECK(channel IN ('nps_survey','legacy_satisfaction_survey',
        'google_play_review','app_store_review','in_app_feedback','support_ticket')),
    rating INTEGER,
    text TEXT NOT NULL,
    platform TEXT NOT NULL CHECK(platform IN ('ios','android','web')),
    CHECK((channel='nps_survey' AND rating IS NOT NULL AND rating BETWEEN 0 AND 10)
       OR (channel IN ('legacy_satisfaction_survey','google_play_review','app_store_review')
           AND rating IS NOT NULL AND rating BETWEEN 1 AND 5)
       OR (channel IN ('in_app_feedback','support_ticket') AND (rating IS NULL OR rating BETWEEN 1 AND 5)))
);
CREATE INDEX idx_feedback_channel_date_user ON feedback(channel,feedback_date,user_id);
