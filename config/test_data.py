"""
Test data configuration for NoteAI automation tests
"""

# App Information
APP_STORE_URLS = {
    'android': 'https://play.google.com/store/apps/details?id=com.hubx.noteai&hl=en',
    'ios': 'https://apps.apple.com/app/id6736834691'
}

# Test User Data
TEST_USER = {
    'username': 'test_user@example.com',
    'password': 'TestPassword123!',
    'name': 'Test User'
}

# Audio Test Data
AUDIO_TEST_DATA = {
    'sample_text': 'This is a test audio note for automation testing. It contains multiple sentences to verify transcription accuracy.',
    'recording_duration': 10,  # seconds
    'expected_keywords': ['test', 'audio', 'note', 'automation']
}

# Translation Test Data
TRANSLATION_DATA = {
    'source_language': 'English',
    'target_languages': ['Spanish', 'French', 'German', 'Portuguese'],
    'sample_text': 'Hello, this is a test note for translation.',
    'expected_translations': {
        'Spanish': 'Hola',
        'French': 'Bonjour', 
        'German': 'Hallo',
        'Portuguese': 'Olá'
    }
}

# Quiz Generation Data
QUIZ_DATA = {
    'quiz_types': ['Multiple Choice', 'True/False', 'Short Answer'],
    'question_counts': [3, 5, 10],
    'sample_content': '''
    The Renaissance was a period of great cultural and artistic flourishing in Europe.
    It began in Italy in the 14th century and spread throughout Europe.
    Famous Renaissance artists include Leonardo da Vinci, Michelangelo, and Raphael.
    The Renaissance marked the transition from medieval to modern times.
    '''
}

# App Navigation Timeouts
TIMEOUTS = {
    'short': 5,      # seconds
    'medium': 15,    # seconds  
    'long': 30,      # seconds
    'transcription': 60,  # seconds for AI processing
    'translation': 45,    # seconds for translation
    'quiz_generation': 60  # seconds for quiz generation
}

# Test Environment Settings
TEST_CONFIG = {
    'take_screenshots': True,
    'screenshot_on_failure': True,
    'implicit_wait': 10,
    'page_load_timeout': 30,
    'app_launch_timeout': 60
}
