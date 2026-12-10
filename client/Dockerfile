FROM debian:bookworm

# Update repositories
RUN apt update && apt upgrade -y

# Install 'ps' and 'sudo' command and manuals, some networking and file editing/info tools and auto completion
RUN apt install -y procps sudo man default-mysql-client iputils-ping traceroute file nano bash-completion

# install the SSH server
RUN apt install -y openssh-server

# Create directories (this is a fix for something that should happen automatically
RUN mkdir -p /var/run/sshd && chmod 0755 /var/run/sshd

# Allow password login
RUN sed -i 's/PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Create a new student user with password 'test1234'
RUN echo 'if [ -f /etc/bash_completion ]; then . /etc/bash_completion; fi' >> /etc/bash.bashrc
RUN useradd -m -s /bin/bash -d /home/student student
RUN echo "student:test1234" | chpasswd

# Add user to the sudo-ers group so student-user can perform root operations
RUN adduser student sudo

# Disable SSL for mysql client
COPY mariadb-client-no-ssl.conf /etc/mysql/conf.d/disable-ssl.cnf

# Start SSH-server (-D prevents it from exiting immediately and thus keep the docker container running)
ENTRYPOINT /usr/sbin/sshd -D

