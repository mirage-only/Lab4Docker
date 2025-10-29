FROM ubuntu:22.04

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    apache2 \
    mysql-server \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN echo '#!/bin/bash\nservice apache2 start\nservice mysql start\ntail -f /dev/null' > /start.sh && chmod +x /start.sh

EXPOSE 80 3306

CMD ["/start.sh"]