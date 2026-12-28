#!/usr/bin/env python3
"""Exact read/write/lseek checks for /dev/kring. Called by test.sh as root.

usage: ring_test.py small   (fresh module, size=16)
       ring_test.py big     (fresh module, size=4096)
"""
import ctypes
import errno
import os
import sys

DEV = "/dev/kring"
libc = ctypes.CDLL(None, use_errno=True)
BAD_PTR = ctypes.c_void_p(8)  # never mapped


def check(desc, want, got):
    if want == got:
        print(f"PASS: {desc}")
    else:
        print(f"FAIL: {desc}\n      expected: {want!r}\n      got:      {got!r}")


def call(fn, *args):
    """Return fn's result, or the errno name if it fails."""
    try:
        return fn(*args)
    except OSError as e:
        return "-" + errno.errorcode.get(e.errno, str(e.errno))


def bad_ptr(name, fd, n):
    """read/write with an unmapped user pointer."""
    ret = getattr(libc, name)(fd, BAD_PTR, ctypes.c_size_t(n))
    return "-" + errno.errorcode[ctypes.get_errno()] if ret < 0 else ret


def contents(limit):
    """Everything from position 0 to EOF, like cat, but gives up past limit."""
    fd = os.open(DEV, os.O_RDONLY)
    data = b""
    try:
        while True:
            part = call(os.read, fd, 4096)
            if not isinstance(part, bytes):
                return part
            if not part:
                return data
            data += part
            if len(data) > limit:
                return f"read() never returned 0 (stopped after {len(data)} bytes)"
    finally:
        os.close(fd)


def put(data):
    fd = os.open(DEV, os.O_WRONLY)
    try:
        return call(os.write, fd, data)
    finally:
        os.close(fd)


def small():
    size = 16
    print("-- not full yet")
    check("empty ring reads as EOF", b"", contents(size))
    check("write 'hello' returns 5", 5, put(b"hello"))
    check("contents", b"hello", contents(size))

    fd = os.open(DEV, os.O_RDWR)
    got = [call(os.read, fd, 2) for _ in range(4)]
    check("2-byte reads advance *ppos, then EOF", [b"he", b"ll", b"o", b""], got)
    os.lseek(fd, 0, os.SEEK_SET)
    check("read into a bad pointer", "-EFAULT", bad_ptr("read", fd, 5))
    check("failed read leaves the position at 0", 0, call(os.lseek, fd, 0, os.SEEK_CUR))
    check("write from a bad pointer", "-EFAULT", bad_ptr("write", fd, 5))
    check("failed write leaves the contents alone", b"hello", contents(size))
    os.close(fd)

    print("-- full, then wrapping")
    check("write 11 more returns 11", 11, put(b"ABCDEFGHIJK"))
    check("exactly full, nothing lost", b"helloABCDEFGHIJK", contents(size))
    check("write 'xyz' to a full ring returns 3", 3, put(b"xyz"))
    check("the 3 oldest bytes are gone", b"loABCDEFGHIJKxyz", contents(size))
    fd = os.open(DEV, os.O_RDONLY)
    check("one read() returns all 16 bytes across the wrap",
          b"loABCDEFGHIJKxyz", call(os.read, fd, 100))
    check("pread 4 bytes at 1", b"oABC", call(os.pread, fd, 4, 1))
    check("pread 10 bytes at 12 stops at the end", b"Kxyz", call(os.pread, fd, 10, 12))
    check("pread at 16 (the end)", b"", call(os.pread, fd, 4, 16))
    check("pread at 1000 (past the end)", b"", call(os.pread, fd, 4, 1000))
    os.close(fd)

    print("-- big writes")
    data = bytes(range(ord("0"), ord("0") + 40))
    check("write 40 bytes to a 16-byte ring returns 40", 40, put(data))
    check("only the last 16 survive", data[-16:], contents(size))
    check("write exactly 16 returns 16", 16, put(b"abcdefghijklmnop"))
    check("contents replaced", b"abcdefghijklmnop", contents(size))

    print("-- file positions")
    a = os.open(DEV, os.O_RDWR)
    b = os.open(DEV, os.O_RDONLY)
    check("fd A reads 3", b"abc", call(os.read, a, 3))
    check("fd B has its own position", b"ab", call(os.read, b, 2))
    check("fd A writes '!!'", 2, call(os.write, a, b"!!"))
    check("the write did not move A's position", 3, call(os.lseek, a, 0, os.SEEK_CUR))
    check("contents", b"cdefghijklmnop!!", contents(size))
    os.close(b)

    print("-- llseek")
    check("SEEK_END 0", 16, call(os.lseek, a, 0, os.SEEK_END))
    check("read at the end", b"", call(os.read, a, 4))
    check("SEEK_END -4", 12, call(os.lseek, a, -4, os.SEEK_END))
    check("read the last 4", b"op!!", call(os.read, a, 10))
    check("SEEK_SET 5", 5, call(os.lseek, a, 5, os.SEEK_SET))
    check("SEEK_CUR +3", 8, call(os.lseek, a, 3, os.SEEK_CUR))
    check("SEEK_CUR -8", 0, call(os.lseek, a, -8, os.SEEK_CUR))
    check("SEEK_SET 6", 6, call(os.lseek, a, 6, os.SEEK_SET))
    for desc, off, whence in (("SEEK_SET -1", -1, os.SEEK_SET),
                              ("SEEK_SET 17", 17, os.SEEK_SET),
                              ("SEEK_CUR -7", -7, os.SEEK_CUR),
                              ("SEEK_END +1", 1, os.SEEK_END),
                              ("SEEK_DATA (unsupported whence)", 0, os.SEEK_DATA)):
        check(desc, "-EINVAL", call(os.lseek, a, off, whence))
    check("failed seeks left the position at 6", 6, call(os.lseek, a, 0, os.SEEK_CUR))
    check("read continues from 6", b"ijk", call(os.read, a, 3))
    os.close(a)


def big():
    size = 4096
    data = bytes(i % 251 for i in range(10000))
    rets = {put(data[i:i + 1000]) for i in range(0, len(data), 1000)}
    check("ten 1000-byte writes each return 1000", {1000}, rets)
    got = contents(size)
    # Don't dump 4 KB on a mismatch; say where it first differs.
    if isinstance(got, bytes) and got != data[-size:]:
        want = data[-size:]
        at = next((i for i, (w, g) in enumerate(zip(want, got)) if w != g),
                  min(len(want), len(got)))
        got = f"{len(got)} bytes, first difference at position {at}"
        check("holds the last 4096 bytes", "4096 bytes, no differences", got)
    else:
        check("holds the last 4096 bytes", True, got == data[-size:] or got)


{"small": small, "big": big}[sys.argv[1]]()
