# Check SMTP Gmail Connection Script

This script checks the connection to `smtp.gmail.com` on port `465` using `openssl s_client`. It retrieves the IP addresses associated with the domain and attempts to establish a connection, reporting the results.

## Usage

```bash 
./check-smtp.sh
```

### Results

Successful connection will output:
```
CONNECTION ESTABLISHED | IP: <IP_ADDRESS>
```

Failed connection will output:
```
NOT CONNECT | IP: <IP_ADDRESS>
```