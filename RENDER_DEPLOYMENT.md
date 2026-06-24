# Deploying JARVIS to Render

This guide will help you deploy your JARVIS AI Assistant to Render.com

## Prerequisites

- Your project pushed to GitHub (✓ Already done!)
- A Render account (free at https://render.com)
- Your Groq API key

## Deployment Steps

### 1. Create a New Web Service on Render

1. Go to [Render Dashboard](https://dashboard.render.com)
2. Click **"New +"** → **"Web Service"**
3. Click **"Connect"** next to your GitHub repository (roshan665/jarvis-ai-assistant)
4. Grant GitHub access if prompted

### 2. Configure Web Service Settings

Fill in the following details:

**Name:** 
```
jarvis-ai-assistant
```

**Environment:** 
```
Python 3
```

**Build Command:**
```
pip install -r requirements.txt && python jarvis_project/manage.py collectstatic --no-input
```

**Start Command:**
```
gunicorn jarvis_project.wsgi:application --bind 0.0.0.0:$PORT
```

**Instance Type:** 
```
Free (or Paid if you want better performance)
```

### 3. Add Environment Variables

Click **"Environment"** section and add these variables:

| Key | Value |
|-----|-------|
| `GROQ_API_KEY` | Your Groq API key from https://console.groq.com |
| `DEBUG` | `False` |
| `SECRET_KEY` | Generate a new Django secret key |
| `ALLOWED_HOSTS` | `jarvis-ai-assistant.onrender.com` (replace with your actual URL) |
| `CSRF_TRUSTED_ORIGINS` | `https://jarvis-ai-assistant.onrender.com` |

**To generate a SECRET_KEY**, run this in Python:
```python
from django.core.management.utils import get_random_secret_key
print(get_random_secret_key())
```

Or use an online generator: [Djecrety](https://djecrety.ir/)

### 4. Deploy

1. Click **"Create Web Service"**
2. Render will automatically deploy your app
3. Watch the build logs in the dashboard
4. Once deployed, you'll get a URL like: `https://jarvis-ai-assistant.onrender.com`

### 5. First Time Setup

After deployment:

1. Visit your Render URL
2. The first load might be slow (free tier spins down after inactivity)
3. Database migrations will run automatically via the Procfile `release` command

## Troubleshooting

### App won't start
- Check the **Logs** tab in Render dashboard
- Verify all environment variables are set
- Ensure `GROQ_API_KEY` is correct

### Static files not loading (CSS/JS missing)
- This is handled by WhiteNoise middleware
- Clear browser cache (Ctrl+Shift+Delete)
- Hard refresh (Ctrl+Shift+R)

### Voice input not working
- Works the same as localhost - need microphone permissions
- HTTPS is automatically provided by Render
- Click microphone button → Allow permissions

### CSRF errors
- Update `CSRF_TRUSTED_ORIGINS` to match your Render URL
- Restart the service after updating environment variables

## Performance Tips

- **Free Tier:** App spins down after 15 minutes of inactivity
- **Paid Tier:** Faster responses, always running
- **Database:** Uses SQLite (good for small projects)
- For production with more users, consider upgrading

## Updating Your App

After making changes locally:

1. Commit and push to GitHub:
   ```bash
   git add .
   git commit -m "Update JARVIS features"
   git push
   ```

2. Render automatically redeploys when you push to `main` branch
   (You can configure this in service settings)

## Monitoring

- View live logs: Render Dashboard → Logs tab
- Monitor performance: Render Dashboard → Metrics tab
- Check for errors in browser console and terminal

## Security Notes

⚠️ **Important:**
- Never commit `.env` file to GitHub (it's in .gitignore)
- Use environment variables for all secrets
- Keep `DEBUG=False` in production
- Regenerate `SECRET_KEY` for production

## Useful Links

- [Render Documentation](https://render.com/docs)
- [Django Deployment Checklist](https://docs.djangoproject.com/en/5.2/howto/deployment/checklist/)
- [Groq API Documentation](https://console.groq.com/docs)

## Support

If you encounter issues:

1. Check Render logs: Dashboard → Logs tab
2. Check Django logs in terminal
3. Visit [Render Support](https://support.render.com)

---

**Your JARVIS app will be live at:** `https://jarvis-ai-assistant.onrender.com` 🚀
