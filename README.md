# Nginx Log Analyser

## Task
The goal of this project is to help you practice some basic shell scripting skills. You will write a simple tool to analyze logs from the command line.

### Requirements

Download the sample nginx access log file from here. The log file contains the following fields:
- IP address
- Date and time
- Request method and path
- Response status code
- Response size
- Referrer
- User agent

You are required to create a shell script that reads the log file and provides the following information:
1. Top 5 IP addresses with the most requests
2. Top 5 most requested paths
3. Top 5 response status codes
4. Top 5 user agents

---

## How to Run
1. **Clone or copy the repository** (if using GitHub):
   ```bash
   git clone https://github.com/d1zblya/nginx-log-analyser.git
   cd nginx-log-analyser
   ```

2. Make the script executable:
    ```bash
    chmod +x nginx-log-analyser.sh
    ```

3. Run the script:
    ```bash
    ./nginx-log-analyser.sh
    ```

4. Check result:
**Example**
```bash
#############################################################
Top 5 IP addresses with the most requests:
178.128.94.113 - 1087 requests
142.93.136.176 - 1087 requests
138.68.248.85 - 1087 requests
159.89.185.30 - 1086 requests
86.134.118.70 - 277 requests
#############################################################
Top 5 most requested paths:
/v1-health - 4560 requests
/ - 270 requests
/v1-me - 232 requests
/v1-list-workspaces - 127 requests
/v1-list-timezone-teams - 75 requests
#############################################################
Top 5 response status codes:
200 - 5740 requests
404 - 937 requests
304 - 621 requests
400 - 260 requests
403 - 23 requests
#############################################################
Top 5 user agents:
DigitalOcean Uptime Probe 0.22.0 (https://digitalocean.com) - 4347
Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36 - 513
Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.36 - 332
Custom-AsyncHttpClient - 294
Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36 - 282
#############################################################
```

**Assignment from:** [Nginx Log Analyser](https://roadmap.sh/projects/nginx-log-analyser) on [roadmap.sh](https://roadmap.sh/)
