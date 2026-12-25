Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224378;
	b=Lmu5DKM6EYDT39KAEr2wcDfyPshT1kAcBE5Q5GXOFKqkDttVLYCxibWkDCjK0Wtt3UiY
	 k0uRvKWmIoJgNayj8golBU271T6GnkuZLk+NsvhyZFiRzSaefiTjPisxoCvhe9jFuV62v
	 PQWuXe0y3WRfcmIoAZco+KzM/o8rFNfg+FT4rsyy+0LNoe6Oo54ZRMSbIfsMHuyCizJNn
	 UXmSoezDIJTzMIu3pBkLKsAz/JBmkpYt7oPs9ki4sx+zvy5mu6riTUnIG5a9aF5RWJK3H
	 3WJrGYu3KbyFZa++VE1TwqHNDQ92decNOjtkCLqz4zGYBSe8kINEFQUqVkexeF7R5Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=p8JtkmgrAMEW5m4iT1j3XgrVn88L0wH9OBqPM2pY2WI=;
	b=3qXZQPrN37vNizSCS+C/DWwsh+I1s2IY8SRY87XaQqBdlJgBtBB/2UKg2/Lq8ecMnw24
	 TbSzuIPJIrWxNCCNkwa11AsKYizw8nKE1+ks4f9XcScad01iLNWEI/vPU6kvkp9LMLBwW
	 4fQxmm89h1ikNkWkHKxYpAmFWQJSBljqFUGeoALawTK61FYmRoqPf4q9WTC31wmrlMztJ
	 fU7TSHGipWzbxIOuljbxZ1yuiprR7S/RjKtsmdhC4rxI3id3L9KoT/1MMHdg+XHqZi2Oi
	 XHivleaIyFxZ/U4OOhZZQoPYyVtTHNacc/3DfGCW4PB53M5T8AikBppOOF4K9c0FJoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="NEIf7/GT";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257D7606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 257D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=NEIf7/GT
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2503519f8f.1
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798224376; x=1798829176; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p8JtkmgrAMEW5m4iT1j3XgrVn88L0wH9OBqPM2pY2WI=;
        b=NEIf7/GTtfg9vjP2v7O+DCXHc+L9ypG947RHXLdfyCKKsKVKEgpnTgdogxYmFwmLty
         GwnDUyyEBo4BIwIU6D5nsVWne8ZiX0SbUrq08CsZbdXa4KLfYq1keN0NoS8IWur8fDy6
         vuDjwDU0Ill5OsYIm82Fpl6aLa1Ay+droB4/OowJIvBrtsJqikAr5fun04Yyi2IvANDI
         r6Pw/ktsasTclRprstCUfLThX3Ys7cdXBYTA5zOH6TqK/V3HCKtP9Z3KNKxZ8P+DNTi4
         KaUUgOYddXTaZ7DVacbGDPW0Aq9ArQwf1m6uSVqndCXvoyGmah9oUrmde9g+NobAlNG5
         7xvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224376; x=1798829176;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p8JtkmgrAMEW5m4iT1j3XgrVn88L0wH9OBqPM2pY2WI=;
        b=kL479J/UybTp7QIaafBn7yBznBYGM9NN0vb8R7V4NCLL/8p3QSoVcCT1lOR/4FlmXj
         Zgf4vU9NaFS8cRdmEo+tKr0ZToD4QmPRCpgqPLLXvSHk5LGfAk9+LQUA0c76jKvHNWKK
         WAESnW+O5QY/SoNo049GrC4FZQpGN/Fw3IO3aVVR6QQTW+NrtiuFME7wGp0r+Zhzalcc
         l0ffu1OqeQdkWmostEEQvwIZOZngPgc7vHtAyHXwxu8L0K7Tfd3tVTxSDGN5yBon2f0F
         h34vgc5EutAqM44uCcAwOUJfDLy4pVzfxwoJylTjBhiDKDmImoANP8GgcXAe69cWopAH
         nFng==
X-Gm-Message-State: AB4q+uGnZ6DWuXxDQQDXBIKZfSpGCH4DruOaoLj84okB47F3KKaG3Qty
	zl0opTtd1DsmvklvoxmX/mEz/6FI8gFlL091mMSkbK/Pb3ci0cW1Szt8atWaOu4WZty0lW/zcbs
	ELhyAaBTeHC8U
X-Gm-Gg: AZFdTZdhwHqmPrvMkhkz5bl3/RuBktxU8ZvZjYvSWhSzT6l27057tW1O63AK/e73OV9
	ENvhE+J4JKS3AmRbNshkM2YR43aQsqRKDw8XaxEjiGbYoppSTXggkBChoFzN2EcDrGIFR8kW2Xs
	IKSeMLkaot/g+ps/XVSeiHgY0lZO7X5qTxt2AvtWwpWnxyEargNjibPraaHISvnmNhi4X0j85Lb
	uOApWvttCII4BOmxrd3jFwWjDBfIYTrl+MwrmKI2VoKkFEFFPIGWMpEvl5risqeiISdeKq5EG+e
	bbqvwBY982RGcTWwTCjLfVOAn2FMWUkXi6cvbR7tiI+J6zQq/H68+wZ4YG6SDY1hX0aNKnLWS1q
	bBwfcIUfGEfXgYauU69m4osRCUVDfTxyFfEUXCZ5O0DqwvH42krA7BfvHqZ1I6ZBI1hZb/TyfN5
	Fipd5Zq/4Kf+vcjqGSavAq2sIhRV8gesWWt+uWe4GHzIM+b8g/7vlOVLefCcmZc83xiGbhzFOGr
	Dymel1gobmlE9fUAaEZtVh761e2bLZ9Slw/5A5a+Fqq66OYDKvvYmGv7e3BVOhIfFMztSCt0QAB
	hYWdAKIKCaKNzAdHXx5a4/qXGJfWp134hTVHD60K/a4pjv9z+Dxe8fjkaLk0bchtxMEg1PZCafh
	4F+4XV2GG+uLuWCDQzcWbyg==
X-Received: by 2002:a5d:5847:0:b0:4e7:4fad:79fe with SMTP id ffacd0b85a97d-4effb7ac370mr22328226f8f.1.1798224376575;
        Fri, 25 Dec 2026 10:46:16 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm21785906f8f.18.2026.12.25.10.46.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:46:15 -0800 (PST)
Date: Fri, 25 Dec 2026 19:46:15 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: dm-devel@lists.linux.dev
Subject: [RFC PATCH blktests 1/4] loop/014: test SEEK_DATA and SEEK_HOLE on
 loop devices
Message-ID: <98a3f43acd7983a3e2ec6c4e5bc520c70358e17f.1798222590.git.lars.ellenberg@linbit.com>
Mail-Followup-To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	dm-devel@lists.linux.dev
References: <cover.1798222590.git.lars.ellenberg@linbit.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798222590.git.lars.ellenberg@linbit.com>

Test that a loop device reports the holes of a sparse backing file on
tmpfs, with and without an offset and size limit. Buffered writes to the
loop device that are not yet written back must be reported as data, also
through a loop device stacked on the loop device. A discard creates a
hole again. Past the end of a truncated backing file, the answer must
agree with what a read does there (zeroes: a hole; I/O error: data).

The new helper loop-seek-fpos attaches the backing file through a file
descriptor with a known file offset and checks that SEEK_DATA and
SEEK_HOLE on the loop device do not move it.

The test is skipped when the kernel returns EINVAL or EOPNOTSUPP for
SEEK_DATA on the loop device.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 src/.gitignore       |   1 +
 src/Makefile         |   1 +
 src/loop-seek-fpos.c |  68 ++++++++++++++++++++++++++++
 tests/loop/014       | 103 +++++++++++++++++++++++++++++++++++++++++++
 tests/loop/014.out   |  43 ++++++++++++++++++
 5 files changed, 216 insertions(+)
 create mode 100644 src/loop-seek-fpos.c
 create mode 100755 tests/loop/014
 create mode 100644 tests/loop/014.out

diff --git a/src/.gitignore b/src/.gitignore
index 72645b9..dd4003f 100644
--- a/src/.gitignore
+++ b/src/.gitignore
@@ -8,6 +8,7 @@
 /discontiguous-io
 /loblksize
 /loop_get_status_null
+/loop-seek-fpos
 /metadata
 /metadata-iopoll
 /mmap-loss
diff --git a/src/Makefile b/src/Makefile
index b9a2266..3e8a241 100644
--- a/src/Makefile
+++ b/src/Makefile
@@ -21,6 +21,7 @@ C_TARGETS := \
 	dio-offsets \
 	loblksize \
 	loop_get_status_null \
+	loop-seek-fpos \
 	mmap-loss \
 	mount_clear_sock \
 	nvme-delay-ioctl \
diff --git a/src/loop-seek-fpos.c b/src/loop-seek-fpos.c
new file mode 100644
index 0000000..a901bb7
--- /dev/null
+++ b/src/loop-seek-fpos.c
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-3.0+
+// Copyright (C) 2026 Lars Ellenberg
+//
+// Attach FILE to the unbound loop device LOOPDEV through a file descriptor
+// with a known file offset, run SEEK_DATA and SEEK_HOLE on the loop device,
+// and check that the file offset of the backing file descriptor is unchanged.
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/ioctl.h>
+#include <linux/loop.h>
+
+#define FPOS 12345
+
+int main(int argc, char **argv)
+{
+	int whence[] = { SEEK_DATA, SEEK_HOLE };
+	int ret = EXIT_FAILURE;
+	int fd, dev, i;
+	off_t pos;
+
+	if (argc != 3) {
+		fprintf(stderr, "usage: %s LOOPDEV FILE\n", argv[0]);
+		return EXIT_FAILURE;
+	}
+	fd = open(argv[2], O_RDWR);
+	dev = open(argv[1], O_RDWR);
+	if (fd < 0 || dev < 0) {
+		perror("open");
+		return EXIT_FAILURE;
+	}
+	if (lseek(fd, FPOS, SEEK_SET) != FPOS) {
+		perror("lseek backing file");
+		return EXIT_FAILURE;
+	}
+	if (ioctl(dev, LOOP_SET_FD, fd) < 0) {
+		perror("LOOP_SET_FD");
+		return EXIT_FAILURE;
+	}
+	for (i = 0; i < 2; i++) {
+		if (lseek(dev, 0, whence[i]) < 0 && errno != ENXIO) {
+			fprintf(stderr, "lseek %s on loop device: %s\n",
+				whence[i] == SEEK_DATA ? "SEEK_DATA" : "SEEK_HOLE",
+				strerror(errno));
+			goto out;
+		}
+	}
+	pos = lseek(fd, 0, SEEK_CUR);
+	if (pos == FPOS) {
+		printf("backing file offset unchanged\n");
+		ret = EXIT_SUCCESS;
+	} else {
+		printf("backing file offset changed: %lld\n", (long long)pos);
+	}
+out:
+	if (ioctl(dev, LOOP_CLR_FD) < 0) {
+		perror("LOOP_CLR_FD");
+		ret = EXIT_FAILURE;
+	}
+	close(dev);
+	close(fd);
+	return ret;
+}
diff --git a/tests/loop/014 b/tests/loop/014
new file mode 100755
index 0000000..446f632
--- /dev/null
+++ b/tests/loop/014
@@ -0,0 +1,103 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Lars Ellenberg
+#
+# Test lseek(SEEK_DATA) and lseek(SEEK_HOLE) on loop devices. The device
+# reports the holes of a sparse backing file and honours the offset and size
+# limit. It sees buffered writes that are not yet written back, also through
+# a stacked loop device. Past the end of a truncated backing file it agrees
+# with what a read does there (zeroes: a hole, I/O error: data), and it does
+# not move the file offset of the backing file descriptor.
+
+. tests/loop/rc
+
+DESCRIPTION="check SEEK_DATA and SEEK_HOLE on loop devices"
+QUICK=1
+
+requires() {
+	_have_program xfs_io
+	_have_src_program loop-seek-fpos
+}
+
+seek_map() {
+	xfs_io -r -c "seek -a -r 0" "$1" | sed 1d
+}
+
+seek_one() {
+	xfs_io -r -c "seek $2 $3" "$1" | sed 1d
+}
+
+test() {
+	local img loop_dev stack_dev MiB=$((1 << 20))
+
+	echo "Running ${TEST_NAME}"
+
+	mkdir "$TMPDIR/tmpfs"
+	mount --types tmpfs testfs "$TMPDIR/tmpfs"
+	img="$TMPDIR/tmpfs/img"
+	truncate -s 16M "$img"
+	for m in 0 4 15; do
+		xfs_io -c "pwrite -q $((m * MiB)) 1M" "$img"
+	done
+
+	if ! loop_dev="$(losetup -f --show "$img")"; then
+		return 1
+	fi
+	if xfs_io -r -c "seek -d 0" "$loop_dev" 2>&1 |
+			grep -Eq "Invalid argument|Operation not supported"; then
+		SKIP_REASONS+=("kernel does not support SEEK_DATA on loop devices")
+		losetup -d "$loop_dev"
+		umount --lazy "$TMPDIR/tmpfs"
+		return 0
+	fi
+
+	echo "sparse backing file"
+	seek_map "$loop_dev"
+
+	echo "buffered write at 8M, not written back"
+	xfs_io -c "pwrite -q $((8 * MiB)) 4k" "$loop_dev"
+	seek_map "$loop_dev"
+	sync "$loop_dev"
+
+	echo "discard at 8M"
+	blkdiscard -o $((8 * MiB)) -l "$MiB" "$loop_dev"
+	seek_map "$loop_dev"
+
+	echo "loop device on the loop device, buffered write at 12M"
+	if ! stack_dev="$(losetup -f --show "$loop_dev")"; then
+		return 1
+	fi
+	xfs_io -c "pwrite -q $((12 * MiB)) 4k" "$stack_dev"
+	seek_map "$stack_dev"
+	losetup -d "$stack_dev"
+	blkdiscard -o $((12 * MiB)) -l "$MiB" "$loop_dev"
+
+	echo "backing file truncated to 10M"
+	truncate -s 10M "$img"
+	seek_one "$loop_dev" -h $((4 * MiB))
+	# Past the end of the file a read returns zeroes (newer kernels) or fails
+	# with EIO (older kernels): the seek answer must agree with the read.
+	if dd if="$loop_dev" iflag=direct bs=1M skip=12 count=1 of=/dev/null \
+			status=none 2>/dev/null; then
+		seek_one "$loop_dev" -h $((10 * MiB)) |
+			sed 's/^HOLE\t10485760$/seek agrees with read/'
+	else
+		seek_one "$loop_dev" -d $((10 * MiB)) |
+			sed 's/^DATA\t10485760$/seek agrees with read/'
+	fi
+	losetup -d "$loop_dev"
+
+	echo "offset 2M, size limit 4M"
+	truncate -s 16M "$img"
+	if ! loop_dev="$(losetup -f --show -o 2M --sizelimit 4M "$img")"; then
+		return 1
+	fi
+	seek_map "$loop_dev"
+	losetup -d "$loop_dev"
+
+	echo "shared backing file descriptor"
+	"$SRCDIR/loop-seek-fpos" "$(losetup -f)" "$img"
+
+	umount --lazy "$TMPDIR/tmpfs"
+	echo "Test complete"
+}
diff --git a/tests/loop/014.out b/tests/loop/014.out
new file mode 100644
index 0000000..37b88ee
--- /dev/null
+++ b/tests/loop/014.out
@@ -0,0 +1,43 @@
+Running loop/014
+sparse backing file
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	15728640
+HOLE	16777216
+buffered write at 8M, not written back
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	8388608
+HOLE	8392704
+DATA	15728640
+HOLE	16777216
+discard at 8M
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	15728640
+HOLE	16777216
+loop device on the loop device, buffered write at 12M
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	12582912
+HOLE	12587008
+DATA	15728640
+HOLE	16777216
+backing file truncated to 10M
+HOLE	5242880
+seek agrees with read
+offset 2M, size limit 4M
+HOLE	0
+DATA	2097152
+HOLE	3145728
+shared backing file descriptor
+backing file offset unchanged
+Test complete
-- 
2.53.0

