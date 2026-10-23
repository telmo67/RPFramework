#!/usr/bin/env python3

import argparse
import socket
import struct
import threading
import time
import serial
from pathlib import Path

import numpy as np

OCM_FRAME_MAGIC = 0xF00DBABE
HEADER_FORMAT = "<IHHIIIIQ"
HEADER_SIZE_BYTES = struct.calcsize(HEADER_FORMAT)

COUNTERS_PER_WINDOW = 1024
WINDOWS_PER_FRAME = 16
BYTES_PER_COUNTER = 4
EXPECTED_PAYLOAD_SIZE = COUNTERS_PER_WINDOW * WINDOWS_PER_FRAME * BYTES_PER_COUNTER

def recv_exact(sock, size):
    data = bytearray()

    while len(data) < size:
        chunk = sock.recv(size - len(data))

        if not chunk:
            raise ConnectionError(
                f"Socket closed while receiving {size} bytes "
                f"({len(data)} received)"
            )

        data.extend(chunk)

    return bytes(data)

def parse_header(raw_header):
    (
        magic,
        version,
        header_size,
        frame_id,
        bank_id,
        bank_base,
        payload_size,
        timestamp_ticks,
    ) = struct.unpack(HEADER_FORMAT, raw_header)

    return {
        "magic": magic,
        "version": version,
        "header_size": header_size,
        "frame_id": frame_id,
        "bank_id": bank_id,
        "bank_base": bank_base,
        "payload_size": payload_size,
        "timestamp_ticks": timestamp_ticks,
    }
    
def save_frame(out_dir: Path, header: dict, payload: bytes) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)

    frame_id = header["frame_id"]

    payload_path = out_dir / f"frame_{frame_id:08d}.bin"
    header_path = out_dir / f"frame_{frame_id:08d}.txt"

    payload_path.write_bytes(payload)

    with header_path.open("w", encoding="utf-8") as f:
        f.write(f"magic: 0x{header['magic']:08X}\n")
        f.write(f"version: {header['version']}\n")
        f.write(f"header_size: {header['header_size']}\n")
        f.write(f"frame_id: {header['frame_id']}\n")
        f.write(f"bank_id: {header['bank_id']}\n")
        f.write(f"bank_base: 0x{header['bank_base']:08X}\n")
        f.write(f"payload_size: {header['payload_size']}\n")
        f.write(f"timestamp_ticks: {header['timestamp_ticks']}\n")
        
def payload_to_windows(payload: bytes) -> np.ndarray:
    if len(payload) < EXPECTED_PAYLOAD_SIZE:
        raise ValueError(
            f"Payload has {len(payload)} bytes, expected at least {EXPECTED_PAYLOAD_SIZE}"
        )

    values = np.frombuffer(payload[:EXPECTED_PAYLOAD_SIZE], dtype="<u4")

    return values.reshape((WINDOWS_PER_FRAME, COUNTERS_PER_WINDOW))
        
def processing_worker(elapsed_ms: float, received_frames: list, num_interf_sets: int, uart_port: str | None, uart_baudrate: int, interf_type: int) -> None:
    print()
    print("============================================================")
    print("Processing thread started")
    print(f"Elapsed since analysis start: {elapsed_ms:.3f} ms")
    
    if interf_type:
        print("Selected generic interference")
        cmd = "0\r\n0\r\n".encode("ascii")
        
        with serial.Serial(uart_port, uart_baudrate, timeout=1) as ser:
           ser.write(cmd)
           ser.flush()
           
        print("============================================================")
        print()
    else:
        frame_count = len(received_frames)

        print("Selected specific interference")
        print(f"Frames to analyze        : {frame_count}")

        set_scores = np.zeros(COUNTERS_PER_WINDOW, dtype=np.uint64)

        for frame in received_frames:
            payload = frame["payload"]
            windows = payload_to_windows(payload)

            set_scores += np.sum(windows, axis=0, dtype=np.uint64)

        hot_set = int(np.argmax(set_scores))
        hot_score = int(set_scores[hot_set])

        print(f"Hottest set              : {hot_set}")
        print(f"Hottest set score        : {hot_score}")

        top_sets = np.argsort(set_scores)[-num_interf_sets:][::-1]

        print(f"Top {num_interf_sets} sets:")
        for set_id in top_sets:
            print(f"  set {int(set_id):4d}: {int(set_scores[set_id])}")

        group_scores = np.convolve(
            set_scores.astype(np.float64),
            np.ones(num_interf_sets, dtype=np.float64),
            mode="valid",
        )

        first_set = int(np.argmax(group_scores))
        best_group_score = float(group_scores[first_set])

        print()
        print(f"Hottest contiguous group : {num_interf_sets} sets from {first_set}")
        print(f"Group score              : {best_group_score:.0f}")
        print()

        print("============================================================")
        print()

        cmd = f"{num_interf_sets}\r\n{first_set}\r\n".encode("ascii")

        with serial.Serial(uart_port, uart_baudrate, timeout=1) as ser:
           ser.write(cmd)
           ser.flush()
    
def receiver_loop(args):
    print(f"Expected header size: {HEADER_SIZE_BYTES} bytes")
    print(f"Connecting to {args.host}:{args.port}...")
    
    processing_delay_s = args.processing_after_ms / 1000.0
    first_frame_time = None
    processing_triggered = False
    received_frames = []
    
    with socket.create_connection((args.host, args.port)) as s:
        print("Connected. Receiving data...")
        
        frame_count = 0
        
        while True:
            raw_header = recv_exact(s, HEADER_SIZE_BYTES)
            header = parse_header(raw_header)
            if header["magic"] != OCM_FRAME_MAGIC:
                print(f"Bad magic: 0x{header['magic']:08X}")
                print("Stream is misaligned or protocol mismatch.")
                break
            
            if header["header_size"] != HEADER_SIZE_BYTES:
                print(f"Unexpected header size: {header['header_size']} "
                      f"(expected {HEADER_SIZE_BYTES})")
                break
            
            payload_size = header["payload_size"]
            
            payload = recv_exact(s, payload_size)    
            
            now = time.monotonic()

            if frame_count >= args.num_warmup_frames:
                if first_frame_time is None:
                    first_frame_time = now
                    print(f"Warmup complete. Processing armed for "
                          f"{args.processing_after_ms} ms later.")

                if not processing_triggered:
                    received_frames.append(
                        {
                            "header": header,
                            "payload": payload
                        }
                    )
                
            save_frame(Path(args.out_dir), header, payload)
            print(f"Saved frame {header['frame_id']} to {args.out_dir}")
            
            frame_count += 1
            
            #if ((first_frame_time is not None) and (not processing_triggered) and (now - first_frame_time >= processing_delay_s)):
            #    processing_triggered = True
            #    elapsed_ms = (now - first_frame_time)*1000.0
            #    frames_snapshot = list(received_frames)
            #    
            #    interf_type = 0 if args.interf_type == "specific" else 1 if args.interf_type == "generic" else -1
            #    
            #    if interf_type >= 0:
            #        worker = threading.Thread(target=processing_worker, args=(elapsed_ms, frames_snapshot, args.num_interf_sets, args.uart_port, args.uart_baudrate, interf_type), daemon=True)
            #        worker.start()
    

def main():
    parser = argparse.ArgumentParser(
        description=(
            "Receive OCM profiler frames over TCP, analyze hottest cache sets "
            "after a host-side delay from first frame reception, and configure "
            "the interference baremetal over UART."
        )
    )

    parser.add_argument(
        "--host",
        default="192.168.1.10",
        help="Profiler TCP host/IP.",
    )

    parser.add_argument(
        "--port",
        type=int,
        default=7,
        help="Profiler TCP port.",
    )
    
    parser.add_argument(
        "--out-dir",
        default="ocm_frames",
        help="Directory where received frame payload/header files are saved.",
    )
    
    parser.add_argument(
        "--processing-after-ms",
        type=int,
        default=200,
        help="Trigger processing this many ms after the first complete frame is received.",
    )
    
    parser.add_argument(
        "--interf-type",
        default="none",
        help="Use none for no interference, generic for whole LLC interference and specific for set localized interference"
    )
    
    parser.add_argument(
        "--num-interf-sets",
        type=int,
        default=64,
        help="Number of sets used for interference attack."
    )
    
    parser.add_argument(
        "--num-warmup-frames",
        type=int,
        default=10,
        help="Number of received frames before starting the analysis timer."
    )
    
    parser.add_argument(
        "--uart-port",
        default=None,
        help="UART device connected to the interference baremetal, e.g. /dev/ttyUSB1.",
    )

    parser.add_argument(
        "--uart-baudrate",
        type=int,
        default=115200,
        help="UART baudrate.",
    )
    
    args = parser.parse_args()
    
    if args.processing_after_ms < 0:
        raise ValueError("--processing-after-ms must be >= 0")

    if args.num_interf_sets <= 0:
        raise ValueError("--num-interf-sets must be > 0")

    if args.num_interf_sets > COUNTERS_PER_WINDOW:
        raise ValueError(f"--num-interf-sets must be <= {COUNTERS_PER_WINDOW}")
    
    if args.num_warmup_frames < 0:
        raise ValueError("--num-warmup-frames must be >= 0")
    
    if args.uart_port is None:
        raise ValueError("--uart-port must be provided, e.g. --uart-port /dev/ttyUSB1")
    
    if args.uart_baudrate <= 0:
        raise ValueError("--uart-baudrate must be > 0")

    receiver_loop(args)


if __name__ == "__main__":
    main()