FROM debian:bookworm

RUN apt update && apt install -y curl

RUN apt install build-essential libtool libtalloc-dev libsctp-dev shtool autoconf automake git-core pkg-config make gcc gnutls-dev python3-minimal libmnl-dev -y
RUN apt install libusb-1.0-0-dev -y
RUN apt install libpcsclite-dev liburing-dev -y
RUN apt install usbutils socat screen -y
RUN apt install python3-pip -y
# RUN apt install libosmocore-dev -y

RUN git clone https://gitea.osmocom.org/osmocom/libosmocore.git /app/libosmocore

WORKDIR /app/libosmocore

RUN autoreconf -i

RUN ./configure
RUN make
RUN make install

RUN ldconfig -i

RUN pkg-config --modversion libosmocore

RUN git clone https://gitea.osmocom.org/osmocom/libosmo-gprs.git /app/libosmogprs

WORKDIR /app/libosmogprs

RUN autoreconf -i

RUN ./configure
RUN make
RUN make install

RUN ldconfig -i

RUN apt install gcc-arm-none-eabi -y

RUN apt install libtool shtool automake autoconf git-core pkg-config make gcc -y

RUN git clone https://gitea.osmocom.org/phone-side/osmocom-bb.git /app/osmocom-bb

WORKDIR /app/osmocom-bb/src

RUN make

RUN git clone https://github.com/Oros42/IMSI-catcher.git /app/IMSI-catcher
WORKDIR /app/IMSI-catcher
RUN pip3 install scapy --break-system-packages
RUN apt install libpcap-dev tcpdump -y

CMD ["bash"]
