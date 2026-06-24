# J.A.R.V.I.S - AI Assistant System

A futuristic AI chat assistant built with Django and the Groq API, featuring a sleek retro-cyberpunk UI inspired by Tony Stark's JARVIS system.

## Features

✨ **Futuristic UI Design**
- Retro-futuristic cyan/neon blue theme
- Three-panel layout with real-time system status
- Animated AI core circle with pulse effects
- Grid background pattern for authentic tech aesthetic

🎤 **Voice & Text Input**
- Type messages for natural conversation
- Voice input support (Web Speech API)
- SEND button for manual submission
- CLR button to clear input field

⚡ **AI-Powered Responses**
- Integration with Groq API (LLaMA 3.1 8B Instant model)
- Fast, intelligent responses
- Maintains context in conversations

🎯 **System Status Display**
- Real-time clock display
- System load indicators
- Audio input visualization
- Error/Activity logging panel

## Prerequisites

- Python 3.10+
- Django 5.2.15
- A Groq API key (get one at [Groq Console](https://console.groq.com))

## Installation

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd workshop
   ```

2. **Create a virtual environment:**
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install dependencies:**
   ```bash
   pip install django groq python-dotenv
   ```

4. **Set up environment variables:**
   Create a `.env` file in the root directory:
   ```
   GROQ_API_KEY=your_groq_api_key_here
   ```

5. **Navigate to the project:**
   ```bash
   cd jarvis_project
   ```

6. **Apply migrations (optional):**
   ```bash
   python manage.py migrate
   ```

7. **Run the development server:**
   ```bash
   python manage.py runserver
   ```

8. **Access the application:**
   Open your browser and go to `http://127.0.0.1:8000/`

## Usage

### Text Input
1. Type your message in the input field
2. Press Enter or click the **SEND** button
3. JARVIS will respond with AI-generated text

### Voice Input
1. Click the **🎤 Microphone** button
2. Grant microphone permissions when prompted (Chrome/Edge/Firefox)
3. Speak your command
4. The system will recognize and process your voice

### Clear Input
- Click the **CLR** button to clear the input field

## Project Structure

```
workshop/
├── jarvis_project/          # Django project root
│   ├── manage.py
│   ├── assistant/           # Main app
│   │   ├── templates/
│   │   │   └── index.html   # UI template
│   │   ├── views.py         # Chat logic
│   │   ├── urls.py
│   │   └── models.py
│   └── jarvis_project/      # Settings
│       ├── settings.py
│       ├── urls.py
│       └── wsgi.py
├── static/                  # Static files
│   ├── style.css           # Futuristic styling
│   └── script.js           # Frontend logic
├── .env                     # Environment variables
├── .gitignore              # Git ignore rules
└── README.md               # This file
```

## Technologies Used

- **Backend:** Django 5.2.15
- **AI Model:** Groq API (LLaMA 3.1 8B Instant)
- **Frontend:** Vanilla JavaScript, HTML5, CSS3
- **Voice Recognition:** Web Speech API
- **Language:** Python 3.10

## Configuration

### Django Settings
- Debug mode is enabled for development
- SQLite database (db.sqlite3)
- CSRF protection enabled
- Static files configured for development

### Groq API Configuration
- Model: `llama-3.1-8b-instant`
- Language: English (US)
- System prompt: "You are JARVIS, a helpful AI assistant."

## Browser Support

- ✅ Chrome/Chromium (Full support)
- ✅ Edge (Full support)
- ✅ Firefox (Full support)
- ⚠️ Safari (Voice input may require HTTPS)

## Troubleshooting

### Voice Input Not Working
- Check microphone permissions in browser settings
- Ensure your microphone is connected and working
- Try Chrome, Edge, or Firefox for best compatibility
- HTTPS is required for some browsers (voice input)

### "Microphone access denied" Error
- Check your browser's site permissions
- Click the lock icon in the address bar
- Enable microphone access for the site
- Refresh the page

### No response from AI
- Verify your Groq API key is valid
- Check your internet connection
- Ensure the `.env` file contains `GROQ_API_KEY`
- Check Django server logs for errors

### Static files not loading
- Run: `python manage.py collectstatic`
- Clear browser cache (Ctrl+Shift+Delete)
- Hard refresh (Ctrl+Shift+R)

## API Key Setup

1. Visit [Groq Console](https://console.groq.com)
2. Sign up or log in
3. Navigate to API Keys section
4. Generate a new API key
5. Copy the key and add it to your `.env` file

## Development Notes

- The application uses Django's built-in development server
- Do NOT use this in production - use a proper WSGI server (Gunicorn, uWSGI)
- For production deployment, set `DEBUG=False` in settings.py
- Use environment-specific `.env` files for different deployment stages

## License

This project is open source and available under the MIT License.

## Author

Created as a workshop project showcasing:
- Django web development
- AI API integration
- Voice recognition
- Modern UI/UX design

## Future Enhancements

- [ ] Conversation history/memory
- [ ] Multiple conversation threads
- [ ] User authentication
- [ ] Response caching
- [ ] Text-to-speech output
- [ ] Dark/Light theme toggle
- [ ] Mobile responsiveness improvements
- [ ] Conversation export (PDF/JSON)

---

**Status:** ✅ Fully Functional

For questions or issues, please open an issue on GitHub.
