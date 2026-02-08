$TTL    604800
@   IN  SOA ns.csne.vcct.com. admin.csne.vcct.com. (
            1         ; Serial
            604800    ; Refresh
            86400     ; Retry
            2419200   ; Expire
            604800 )  ; Negative Cache TTL

    IN  NS  ns.csne.vcct.com.
ns  IN  A   192.168.8.132
@   IN  A   192.168.8.132
