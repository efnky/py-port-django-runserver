# py-port-django-runserver 🔴

Django started with **`python manage.py runserver 0.0.0.0:8001`** in the Procfile.

## Expected on deploy
**No special regex for `manage.py runserver <host:port>` → AI fallback (Django
default 8000).** The app binds 8001 (from the runserver argument), but the port
inference likely won't parse the runserver port and falls back to the Django
default 8000 → routing hits 8000 while the app listens on 8001 → mismatch / no
healthy upstream. Verify the inferred port vs the actual bind (8001).

## Run
```bash
pip install -r requirements.txt
python manage.py runserver 0.0.0.0:8001
```
