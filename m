Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224397;
	b=X8D6L+DnaAsHhl4U/i2F1p2MUUTCB8UkZB0sDZW2e7kJLzxloBuju7Z3acvUyRSTbivM
	 dBu8xDa9bo4npQhw3VD/tWd/98Rt3ZaSvI6tlsC9W5sHSCb89AVrHx7TEDkPR57zSvsce
	 gD57dN8kwkAl97Xvs7ktpFlmG3lR92YOIXu5Sv5aLHcTKFdvpzDy5ywvdCAPjjdL+0dg6
	 TA9Yh47gnb3vuPmYE+3jKD+bvteKrtyZc+RUGkzJOGdkbu6rWNRAg3+ZjQLY/aC0IluBa
	 akVrJwqyMSJ8BAfU3X1BLYIQLM2UVgnWuE8UhsILsr81C5iAb8r4lz/iDbyb9L7LdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lG4pipvTEaU9by+QS1KBUymYReWK9XAUcPAWOqYJYIw=;
	b=c3zGixFy5r2L6h/QGENmY/H3SwzEvUYA+tzM5ITPi8hfANtDRiY0KyKDBEpJimBL9NxY
	 VjwvRWCmRv0sbaMlVGIyPXIpFvJS3TD/tcwug/mDJvzoRPmzttbd6ZBpA3rzfB/gkIa8h
	 SzSmy1PoHUzdrcod+F+CruKRTrkmqGYsPwbpbEfNwipz+E7KH4GY4jJCa+u+AyExpKnzI
	 +tDL0RMHUiHy0QmGdK7IZGiaBrWLybesm00o68yU91KryJ7xpjDM0V+oou2V07hjqEglh
	 37QCgxs36r2ekGe7Dn5jXbF0BwxrAABy9HtM45Yt7VJLz4Lalh2P8uzdKB9OYh3Anyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OE+UoXMS;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FA2606A31F
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94FA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OE+UoXMS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1507310a7so811627f8f.0
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798224395; x=1798829195; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lG4pipvTEaU9by+QS1KBUymYReWK9XAUcPAWOqYJYIw=;
        b=OE+UoXMS2exQ8c6udHuhW5PtCQrroMFWnW/pM7JbwYhwtepn6fC5Kdx4c9QD9GukAv
         mnqxkTK+4IdrBaOUe7H6x8Ifvui7gb5g8JcaE88IvdNKj3EY9U0Q8ptK191ELbM2890R
         6bJYyd1M4xGbR87V29ZsCt+sldwc/hDFwuoCZWIEkGmWeHBP6X21DTwlHnGxHUPnO624
         u0ZztmZudVh0vA50zPkUNj83X08rSaGbSpup3YL5lAsG8Li6Aefn/Fc0KTunzbiQIc4B
         X6qdUoZAy0WIBJAVa5XSQKbNss/8ZsargoCaO9rOkLj3SfgsBvJIJ+gF91TXe6dAjpLo
         r1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224395; x=1798829195;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lG4pipvTEaU9by+QS1KBUymYReWK9XAUcPAWOqYJYIw=;
        b=hAtRFpt/V7gLq6tRafpJZNXF8rbFgvfTkcFwVaVf0FoxiCazuSxvSa1KRAeWhhCBkW
         u4/QqFlj6JEQo61aLLi+aB8uKmmCjRBOF1Es6jIE9uOEjAxwJeysTS13kMNsbc+CZlVa
         liuoolAP0evz447VryElGgPN9qQDroKFLzt8dd8DaxBqgY5h6jMSSXld41lsn2Wzi+3E
         Xx+0EFK7lai3+oD99Q275/Yxu9nF7LPbCh3IVVqn59E/X/aLHHVHR0RhZ/37ncNRgsVq
         52xgE34+nkBVKUCXK1nv3vsKyg5VpTYRxj+988EOmgLj1DGkpdLjPqrPBpbDnyHrsOAk
         0hhw==
X-Gm-Message-State: AB4q+uGdd6pipbxO7s2eqlgYkOyKGzXnCwCj6GAID263yur3OVXja2jY
	IFi8TZ7zguX4KHO2yrnI7kudQvu4Fmm6GN6zAiaUWUGN06Egor7une2KwEtlnFKfJOa5p4hZomy
	34AH8OhWc9qhx
X-Gm-Gg: AZFdTZcfPRBJQBk2uF1OERnSyTMieFazyH6RCHxZyA0oowgt5uQEas5iMSLMoCXy8Ru
	zjwxFaGjAa8VYC7m0NBlgOUm65Z6/x4a5OG66+VI51/kwcsHzyzIGkSVr/vCCaVycYoIBt+r0g8
	SdCk0uKzLtaR+VQp8VZYsA0Ae9ZOoyVa6BuHYzBupDao3yABJHhQ/aT96mhoVzUgPcNdIuNUXs9
	qg7XtBOKlyA8dJL/67OM+1f5jOWWLwtzJlExDMuFUMuBfZJvXx19By1+UIEpSQyCJg8M7PfQWwE
	jDffhDiDnX6aKngFuP9SZM5DPXod7NLO89SpZFDXCYG40vf/8a31+MwKOxMGhiN9CB5ZhsnBVAP
	guKM3rc7j8yZydxzsShaLSd7ke7yf8Utw8eXII9/kdxubAIrTemvCY7ITL6YDICT6rHNh0O+lVT
	taJmJZwCjUnLhwW285vyykTIRW8KBKlNnATM/Hvmv+oBovwnjah3DwyWBt2XPwcSrHHJoCSzRVI
	M0BFRBcsUhsadsSvH2tUNx5JYCa9CSmMBtpf2j/emJcmKF7bB5ArBlCfnY8GZC+z8hOLNV6xO6w
	7Ph/Nfqbb67/+r4zRHFBaDmPUqdoxc4Y+KeNJSyuSzMNDR5V92KHlqbz/CBQJGBaeRLh8S9Zrit
	f1p4Pue+orr1hpZzxe1nqXw==
X-Received: by 2002:a05:6000:2994:10b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4eff7c21a04mr18986529f8f.21.1798224394966;
        Fri, 25 Dec 2026 10:46:34 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm18945995f8f.39.2026.12.25.10.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:46:34 -0800 (PST)
Date: Fri, 25 Dec 2026 19:46:34 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: dm-devel@lists.linux.dev
Subject: [RFC PATCH blktests 4/4] block/054: test SEEK_DATA and SEEK_HOLE on
 null_blk devices
Message-ID: <6156c20739c1fa742eab7201b353d00b793ab13b.1798222590.git.lars.ellenberg@linbit.com>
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

Check lseek(SEEK_DATA/SEEK_HOLE) on memory-backed null_blk devices:
written blocks are data, unwritten and discarded blocks are holes, blocks
in the write cache and bad blocks are data. Devices without memory
backing, and zoned devices, return EINVAL or EOPNOTSUPP.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 tests/block/054     | 127 ++++++++++++++++++++++++++++++++++++++++++++
 tests/block/054.out |  45 ++++++++++++++++
 2 files changed, 172 insertions(+)
 create mode 100755 tests/block/054
 create mode 100644 tests/block/054.out

diff --git a/tests/block/054 b/tests/block/054
new file mode 100755
index 0000000..0c71de2
--- /dev/null
+++ b/tests/block/054
@@ -0,0 +1,127 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Lars Ellenberg
+#
+# Test lseek(SEEK_DATA) and lseek(SEEK_HOLE) on memory-backed null_blk
+# devices. Written blocks are data, unwritten and discarded blocks are holes,
+# with 4096 and 512 byte blocks. Blocks in the write cache are data, and bad
+# blocks are data because reads of them fail. Zoned and non-memory-backed
+# devices do not support SEEK_DATA.
+
+. tests/block/rc
+. common/null_blk
+
+DESCRIPTION="check SEEK_DATA and SEEK_HOLE on null_blk devices"
+QUICK=1
+
+requires() {
+	_have_program xfs_io
+	_have_null_blk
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
+seek_unsupported() {
+	if ! xfs_io -r -c "seek -d 0" "$1" 2>&1 |
+			grep -Eq "Invalid argument|Operation not supported"; then
+		echo "$1: SEEK_DATA does not fail with EINVAL or EOPNOTSUPP"
+	fi
+}
+
+# Write $3 bytes at offset $2 to device $1, bypassing the page cache.
+write_direct() {
+	xfs_io -d -c "pwrite -q -b $3 $2 $3" "$1"
+}
+
+test() {
+	local dev=/dev/seek0 KiB=1024 MiB=$((1 << 20))
+
+	echo "Running ${TEST_NAME}"
+
+	_remove_null_blk_devices
+	if ! _configure_null_blk seek0 size=16 memory_backed=1 discard=1 \
+			blocksize=4096 badblocks_once=1 power=1; then
+		return 1
+	fi
+
+	if xfs_io -r -c "seek -d 0" "$dev" 2>&1 | grep -Eq "Invalid argument|Operation not supported"; then
+		SKIP_REASONS+=("kernel does not support SEEK_DATA on null_blk")
+		_exit_null_blk
+		return
+	fi
+
+	echo "empty device"
+	seek_map "$dev"
+
+	echo "writes at 1M and 8M, unaligned offsets"
+	write_direct "$dev" "$MiB" $((4 * KiB))
+	write_direct "$dev" $((8 * MiB)) $((64 * KiB))
+	seek_map "$dev"
+	seek_one "$dev" -d $((MiB + 1))
+	seek_one "$dev" -h $((MiB + 1))
+	seek_one "$dev" -d $((MiB + 4 * KiB))
+
+	echo "discard at 8M"
+	blkdiscard -o $((8 * MiB)) -l $((32 * KiB)) "$dev"
+	seek_map "$dev"
+
+	echo "bad blocks at 2M, before and after a read"
+	echo "+4096-4103" > /sys/kernel/config/nullb/seek0/badblocks
+	seek_map "$dev"
+	seek_one "$dev" -d $((MiB + 4 * KiB))
+	dd if="$dev" of=/dev/null bs=4k skip=512 count=1 iflag=direct \
+		status=none 2>/dev/null
+	seek_map "$dev"
+
+	echo 0 > /sys/kernel/config/nullb/seek0/power
+	rmdir /sys/kernel/config/nullb/seek0
+
+	echo "block size 512"
+	if ! _configure_null_blk seek0 size=16 memory_backed=1 blocksize=512 \
+			power=1; then
+		return 1
+	fi
+	write_direct "$dev" $((3 * MiB)) 512
+	seek_map "$dev"
+	echo 0 > /sys/kernel/config/nullb/seek0/power
+	rmdir /sys/kernel/config/nullb/seek0
+
+	echo "write cache"
+	if ! _configure_null_blk seek0 size=16 memory_backed=1 cache_size=1 \
+			power=1; then
+		return 1
+	fi
+	write_direct "$dev" $((5 * MiB)) $((4 * KiB))
+	seek_map "$dev"
+	xfs_io -c fsync "$dev"
+	seek_map "$dev"
+	echo 0 > /sys/kernel/config/nullb/seek0/power
+	rmdir /sys/kernel/config/nullb/seek0
+
+	echo "not memory-backed, zoned"
+	if ! _configure_null_blk seek0 size=16 power=1; then
+		return 1
+	fi
+	seek_unsupported "$dev"
+	echo 0 > /sys/kernel/config/nullb/seek0/power
+	rmdir /sys/kernel/config/nullb/seek0
+
+	if _check_kernel_option BLK_DEV_ZONED; then
+		if ! _configure_null_blk seek0 size=16 memory_backed=1 \
+				zoned=1 zone_size=4 power=1; then
+			return 1
+		fi
+		seek_unsupported "$dev"
+		echo 0 > /sys/kernel/config/nullb/seek0/power
+		rmdir /sys/kernel/config/nullb/seek0
+	fi
+
+	_exit_null_blk
+	echo "Test complete"
+}
diff --git a/tests/block/054.out b/tests/block/054.out
new file mode 100644
index 0000000..1340f1e
--- /dev/null
+++ b/tests/block/054.out
@@ -0,0 +1,45 @@
+Running block/054
+empty device
+HOLE	0
+writes at 1M and 8M, unaligned offsets
+HOLE	0
+DATA	1048576
+HOLE	1052672
+DATA	8388608
+HOLE	8454144
+DATA	1048577
+HOLE	1052672
+DATA	8388608
+discard at 8M
+HOLE	0
+DATA	1048576
+HOLE	1052672
+DATA	8421376
+HOLE	8454144
+bad blocks at 2M, before and after a read
+HOLE	0
+DATA	1048576
+HOLE	1052672
+DATA	2097152
+HOLE	2101248
+DATA	8421376
+HOLE	8454144
+DATA	2097152
+HOLE	0
+DATA	1048576
+HOLE	1052672
+DATA	8421376
+HOLE	8454144
+block size 512
+HOLE	0
+DATA	3145728
+HOLE	3146240
+write cache
+HOLE	0
+DATA	5242880
+HOLE	5246976
+HOLE	0
+DATA	5242880
+HOLE	5246976
+not memory-backed, zoned
+Test complete
-- 
2.53.0

