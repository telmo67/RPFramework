#!/usr/bin/env python3

import socket
import struct
import argparse
from pathlib import Path

OCM_FRAME_MAGIC = 0xF00DBABE

# C struct:
# u32 magic
# u16 version
# u16 header_size
# u32 frame_id
# u32 bank_id
# u32 bank_base
# u32 payload_size
# u64 timestamp_ticks
HEADER_FORMAT = "<IHHIIIIQ"
HEADER_SIZE = struct.calcsize(HEADER_FORMAT)


def recv_exact(sock: socket.socket, size: int) -> bytes:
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


def parse_header(raw: bytes) -> dict:
    (
        magic,
        version,
        header_size,
        frame_id,
        bank_id,
        bank_base,
        payload_size,
        timestamp_ticks,
    ) = struct.unpack(HEADER_FORMAT, raw)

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


def dump_words(payload: bytes, bank_base: int, max_words: int | None = None) -> None:
    word_count = len(payload) // 4

    if max_words is not None:
        word_count = min(word_count, max_words)

    for i in range(word_count):
        value = struct.unpack_from("<I", payload, i * 4)[0]
        addr = bank_base + (i * 4)
        print(f"[0x{addr:08X}] = 0x{value:08X}")


def save_frame(out_dir: Path, header: dict, payload: bytes) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)

    frame_id = header["frame_id"]
    bank_id = header["bank_id"]

    payload_path = out_dir / f"frame_{frame_id:08d}.bin"
    header_path = out_dir / f"frame_{frame_id:08d}.txt"

    payload_path.write_bytes(payload)

    with header_path.open("w", encoding="utf-8") as f:
        for key, value in header.items():
            if key in {"magic", "bank_base"}:
                f.write(f"{key}: 0x{value:08X}\n")
            else:
                f.write(f"{key}: {value}\n")

class TimestampUnwrapper:
    def __init__(self, bits: int = 32):
        self.modulus = 1 << bits
        self.prev_raw = None
        self.wrap_count = 0

    def unwrap(self, raw: int) -> int:
        raw = raw & (self.modulus - 1)

        if self.prev_raw is not None:
            if raw < self.prev_raw:
                self.wrap_count += 1

        self.prev_raw = raw
        return raw + self.wrap_count * self.modulus

def main() -> None:
    parser = argparse.ArgumentParser(
        description="Receive RPU OCM profiler frames over TCP."
    )
    parser.add_argument("--host", default="192.168.1.10", help="RPU board IP")
    parser.add_argument("--port", type=int, default=7, help="RPU TCP port")
    parser.add_argument(
        "--max-frames",
        type=int,
        default=0,
        help="Number of frames to receive. 0 means forever.",
    )
    parser.add_argument(
        "--dump-words",
        type=int,
        default=16,
        help="Number of 32-bit words to print per frame. Use -1 to print all.",
    )
    parser.add_argument(
        "--out-dir",
        default="ocm_frames",
        help="Directory where received payloads are saved.",
    )
    parser.add_argument(
        "--no-save",
        action="store_true",
        help="Do not save received payloads to files.",
    )
    parser.add_argument(
        "--counts-per-second",
        type=float,
        default=None,
        help="RPU timer COUNTS_PER_SECOND. If provided, prints frame delta/rate.",
    )

    args = parser.parse_args()

    max_words = None if args.dump_words < 0 else args.dump_words
    out_dir = Path(args.out_dir)

    print(f"Expected header size: {HEADER_SIZE} bytes")
    print(f"Connecting to {args.host}:{args.port}...")

    with socket.create_connection((args.host, args.port)) as sock:
        print("Connected. Waiting for OCM frames...")

        frame_counter = 0
        
        timestamp_unwrapper = TimestampUnwrapper(bits=32)
        prev_unwrapped_timestamp_ticks = None

        while args.max_frames == 0 or frame_counter < args.max_frames:
            raw_header = recv_exact(sock, HEADER_SIZE)
            header = parse_header(raw_header)

            if header["magic"] != OCM_FRAME_MAGIC:
                print(f"Bad magic: 0x{header['magic']:08X}")
                print("Stream is misaligned or protocol mismatch.")
                break

            if header["header_size"] != HEADER_SIZE:
                print(
                    f"Unexpected header size: {header['header_size']} "
                    f"(expected {HEADER_SIZE})"
                )
                break

            payload_size = header["payload_size"]
            payload = recv_exact(sock, payload_size)

            print()
            print("============================================================")
            print(f"Frame ID        : {header['frame_id']}")
            print(f"Version         : {header['version']}")
            print(f"Bank ID         : {header['bank_id']}")
            print(f"Bank base       : 0x{header['bank_base']:08X}")
            print(f"Payload size    : {payload_size} bytes")
            print(f"Timestamp ticks : {header['timestamp_ticks']}")

            if args.counts_per_second is not None:
                raw_timestamp_ticks = header["timestamp_ticks"]
                timestamp_ticks = timestamp_unwrapper.unwrap(raw_timestamp_ticks)

                print(f"Timestamp raw   : {raw_timestamp_ticks}")
                print(f"Timestamp unwrapped ticks : {timestamp_ticks}")

                timestamp_s = timestamp_ticks / args.counts_per_second
                print(f"Timestamp       : {timestamp_s:.9f} s")
                if prev_unwrapped_timestamp_ticks is not None:
                    dt_ticks = timestamp_ticks - prev_unwrapped_timestamp_ticks
                    dt_s = dt_ticks / args.counts_per_second
                    rate_hz = 1.0 / dt_s if dt_s > 0 else float("inf")
                    
                    print(f"Δt frame        : {dt_s:.9f} s")
                    print(f"Frame rate      : {rate_hz:.6f} Hz")
                    
                    window_dt_s = dt_s / 16.0
                    window_rate_hz = 1.0 / window_dt_s if window_dt_s > 0 else float("inf")
                    
                    print(f"Δt per window   : {window_dt_s:.9f} s")
                    print(f"Window rate     : {window_rate_hz:.6f} Hz")
                
                prev_unwrapped_timestamp_ticks = timestamp_ticks

            print("============================================================")

            dump_words(payload, header["bank_base"], max_words=max_words)

            if not args.no_save:
                save_frame(out_dir, header, payload)
                print(f"Saved payload/header to: {out_dir}")

            frame_counter += 1

if __name__ == "__main__":
    main()