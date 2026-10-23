#!/bin/bash
ssh-keygen -f "/home/${USER}/.ssh/known_hosts" -R "192.168.42.15"

scp decrypted.bin encrypted_arena.bin encrypted_frame.bin lorem root@192.168.42.15:
