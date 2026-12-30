# Networking notes

## Basics

- **LAN:** a small local network, like home wifi. **WAN:** a large one, like the internet.
- **Switch:** connects devices inside one network. **Router:** connects networks together. **Firewall:** decides what is allowed in and out.
- **IP address:** like a home address. It can change when you join another network.
- **MAC address:** like a fingerprint. It belongs to the network hardware.
- **Port:** like a flat number. It gets data to the right app. 22 = SSH, 53 = DNS, 80 = HTTP, 443 = HTTPS.
- **TCP:** like tracked post. Lost data is sent again. **UDP:** like a flyer through the door. Faster, but no guarantee.

## OSI model

| Layer | Name | What it is for |
|---|---|---|
| 7 | Application | What the user sees, such as HTTP |
| 6 | Presentation | Formats and encrypts data |
| 5 | Session | Opens, keeps and closes the conversation |
| 4 | Transport | Ports, TCP and UDP |
| 3 | Network | IP addresses and routing |
| 2 | Data Link | MAC addresses and switches |
| 1 | Physical | Cables and wifi signals |

Sending goes down the layers. Receiving goes back up.

## DNS

- Turns names into IP addresses
- **A record:** points to an IPv4 address (numbers)
- **CNAME:** points to another name (words)
- Lookup order: root, then the ending (`.com`), then the domain's own name server

## Routing

- Routers use a **routing table** to choose the next hop
- **Static:** set by hand. **Dynamic:** updates itself.
- **OSPF:** used inside one organisation. **BGP:** used between organisations.

## Subnetting

- `/24` means the first 24 bits (the first three numbers) are the network
- The first address is the network address and the last is the broadcast address
- A bigger slash means a smaller network: `/24` = 256 addresses, `/25` = 128, `/26` = 64

## NAT

- Lets many devices share one public IP address

## Troubleshooting

- `ping`: are you there?
- `dig` or `nslookup`: what is the IP address?
- `traceroute`: which way does the data go?
- `curl -I`: does the web page answer?
