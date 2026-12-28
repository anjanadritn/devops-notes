# Incident 001: nginx failed to restart

- Problem: nginx failed to restart
- Test command: sudo nginx -t
- Cause: invalid line "broken" added to /etc/nginx/nginx.conf
- Fix: sudo cp /etc/nginx/nginx.conf.bak /etc/nginx/nginx.conf
- Verified: curl -I http://localhost returned 200 OK
