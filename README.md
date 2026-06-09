# 🖧 Network Health Check

A Bash script that checks a server's network health and generates a report.

---

## How to Run

```bash
chmod +x network_health_check.sh
./network_health_check.sh
```

## Screenshots

### 1. Server & Network Information

![Server and Network Info](screenshots/server-network-info.png)

Shows the hostname, current user, date/time, IP address, default gateway and DNS server.

### 2. Internet Connectivity & DNS

![Connectivity and DNS](screenshots/connectivity-dns.png)

Pings `8.8.8.8` to check internet access and resolves `google.com` to verify DNS is working.

### 3. Website Availability

![Website Availability](screenshots/website-availability.png)

Checks if `google.com`, `github.com` and `amazon.com` are reachable.

### 4. Generated Report File

![Report File](screenshots/report-file.png)

The `network_report.txt` file saved in the home directory containing the full output.
