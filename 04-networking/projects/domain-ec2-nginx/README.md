# Networking: my own domain on an AWS server

## What I built

A website with my own domain name, running on an AWS server (EC2) with NGINX.

![The NGINX page on my domain](images/domain-nginx.png)

## How I did it

I was guided through this step by step the first time. My next goal is to rebuild it on my own using only my notes.

1. Launched an EC2 instance (Ubuntu, t3.micro) in London
2. Opened port 22 (SSH) to my own IP address only, and port 80 (HTTP) to everyone
3. Logged in with SSH and installed NGINX
4. Bought `akramibrahim.uk` on Cloudflare
5. Added an A record pointing the domain to the server's public IP address

## Commands I used

On my Mac:

```bash
mkdir -p ~/.ssh
mv ~/Downloads/nginx-key.pem ~/.ssh/
chmod 400 ~/.ssh/nginx-key.pem
ssh -i ~/.ssh/nginx-key.pem ubuntu@<server-ip>
```

On the server:

```bash
sudo apt update
sudo apt install -y nginx
systemctl status nginx
```

Checking it worked:

```bash
curl -I http://localhost          # on the server
curl -I http://<server-ip>        # on my Mac
dig +short akramibrahim.uk        # on my Mac
```

## Screenshots

**Firewall rules (security group)**

![Port 22 and port 80 open](images/firewall-rules.png)

**A record in Cloudflare**

![A record pointing to the server](images/a-record.png)

**DNS check**

![dig showing the server's IP address](images/dig-check.png)

## What went wrong

The page wouldn't load in Brave.

I remembered from the troubleshooting lesson to check my own side first, including the browser, before anything else. This led me to try a different tab and a different browser, and the page worked in Safari.

I was also shown how to use `curl` to check that the server was fine, which pointed to the browser.

## How it fits together

1. Someone types `akramibrahim.uk`
2. DNS looks up the A record and gives back the server's IP address
3. The browser goes to that address on port 80
4. The security group lets it in, and NGINX sends the page

The server may be switched off now, to save credit.

My notes from the lessons are in [networking-notes.md](../../notes/networking-notes.md).
