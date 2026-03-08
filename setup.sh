#!/bin/bash
# (c) J~Net 2025
#
python3.12 -m venv venv
PYTHON_PATH=$(which python3.12)
source venv/bin/activate
    
sudo apt update
sudo apt install -y git python3 python3-pip net-tools

git clone https://github.com/lgandx/Responder.git
cd Responder

pip3 install netifaces pycryptodome
pip install aioquic

sudo ./venv/bin/python Responder.py -I eth0

