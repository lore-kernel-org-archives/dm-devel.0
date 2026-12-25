Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224384;
	b=PlB5WKGXg2gGd6KKYW7Fp/aVL8GKa0GHUcbPRyzFs3xvo+5o1Hdu2Z7Ap4y9wZrKk3cr
	 jmM0QqlmtHLWBKSrvpgoZTx+S/F7lqPMUwTxBNUu5FgilrJbOR5N99TdtL8JqqKulVZz8
	 zbul0DrUjG4bKpN/y6K3+N9QyOaOFBXQ82x+jsvdmkixohGeDkC2aJpQDy7dXcAM8xKmE
	 e693vAEgzdOw5owC/19gc6wc0zIQbXe8M0+90BXVHot0+LFz2iovDTXtsfil0FaXl9qSp
	 k6B7Alcil7tmDRqRkCJAdKmOTtvpzWNwGmMrRmrzLHAmN2DKM/4rAJd6M07uGA3BWAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=245qgno82OLruIWGPDwBlXFNJXey2E8AilUa38hZUrU=;
	b=uKz1BctUd0Taj9yIryQQFiDt6g5ccN//bsCFBTL1M7+pyMcrFbUSOr5+kDUCRTgP5d9Z
	 JCiYVOdNd/r1lATu2BLoL1/DITUCM8/+ic1U2wSxSJe8JfJTh7ObO86LewW7afDBpFfIs
	 s21LGAtWKzNqFsDdbHf9US55qTqau6JShVOdMueN0ecHpBNTYUPFDa1SmW+b/qHkpMvip
	 6WZom6Sq3LDmlTbqQ5CMMnN6Q0hsleY5pM8El38/28q40Ca2puKcy2/gpk1Ptq7OLEQW2
	 KYC6awU08pEBZIB5HSsyiYdIFys3c0EF+pfwVdMOSnt+9XUUy9JQL6vI/u/N5rhUfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Xp+1QZFw;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8543C606A31F
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8543C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Xp+1QZFw
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso22935485e9.3
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798224383; x=1798829183; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=245qgno82OLruIWGPDwBlXFNJXey2E8AilUa38hZUrU=;
        b=Xp+1QZFwCBw95QZfOktmFaNb0d/XCL88y33A4DgmPPUs1DHh5GLW0e0CpIJF+S7wDK
         QwZ/FKpPOktkBfIS+fNDR9SMe0TCGAl+bugPXjTEdWjvRporRfjKTXhDi3HC9PolbOtd
         bclUaPzoRZjGM6mEVa5iujcu/bjQWBMCe2ZQOUpcBp5jLg3laKtqyQ7pMmcvn9lEsIko
         2P05VBxNeTPcFFtdPona8VQ73uEpu9jfk1CIi3T5z89E0KCLQgP/m5I2wJKWdPnNvuM5
         K245cGjPGbvjgVDInaxFfWK8zDeZ0G1Ndr1s0B1CH4UA3KQpoRwyJ/gShusZH/TdOJxb
         WLPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224383; x=1798829183;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=245qgno82OLruIWGPDwBlXFNJXey2E8AilUa38hZUrU=;
        b=npEdFILMakcGT3TDuMsOGa80L7rKUdhC2wxQyBS9+UVaFN02BhFCDa6bK51BArdYrY
         tfAOKUK9Yp7pkBjL7FG6riSRPicSm7XADf5kpRW5Qr46ZWVuu76p4GJjMiabtKPOzVH2
         but9APJPPHx431XsX3omDGn8VplLzzNqqEq7ckOHahN440Z/Kh6g5GJSEwaNbJ7R8OIE
         Jq0JlWGtr3Lq8QW1w2eLziRMWrWagTaC0oeb3gPcIBl4Bpao/KL3PR06EbKJGelZx/ui
         MMylpT+dzbaMU6QrOp7L19XcqCD5th0HsEqQy0CxQwSzNZDtLr5sYKdkfRxW/fFh/jFE
         Z0Zw==
X-Gm-Message-State: AB4q+uEf1lcvv/VJQJFeZZmfy2BMU8nfEK6LkD+m8jfsIX+SihaOsDHZ
	yi9oAsG87Ln6YlWgOlO1xEvzIvA4xUzFlgVyxhzDbrZ3PNHp4RpF7PUnGm01M0fJBPFLK4wg0tW
	+dUvuMs94D7B6
X-Gm-Gg: AZFdTZeLAqWjnnozpCypM8Mu7Aj3HyM91UdLNIX396F6MJE6eLieRxJ6VdQE62F3DJv
	riLZoGtn7OM4+z1lUpwddyr13kXdnsNa3aBLGuZnBXC8fs4AIaGUdAmeowtEinuvYXdQ+iTlf3h
	puoUNAIFR6/vXZeP/ZXTLu0r3rI9IS4e6MvKUSo/SOFviimBLh7FtvXfshG4z9IuWuo6oUjKCFC
	TdriLUBij7tuNBJIWvtxyzqteXQ4w0vjWG8eN9P44FoC7Jjla0Hto9d8ClKVJdAou9K701ew098
	y+vw2+zgI8qsc0XOy+cuOLHJUImle6dCju1Rjb92d7yTJ4MbaugLnzAqFtTzuxEdZR/Mta5vyMG
	VGpci9jebm3ABgdGm1jS7DaeLFKYCY0KSmz1+WVRZCctVNaN/V5t2HZpTNTrM/+umJ/0uJueELZ
	zsr9cK+OA2XGiFCDz1d0qTh07L+zo2/CsTh0U3XFcEH4e23JbNjdZ2ugo7DJ88NVdP1UNraDNGT
	ECb5ELXzj7WsjBRYN56RxC8F4dmFOvRSn4POIaYwprbdchbSH96fl4Pijww9f4b2Vi94WVECt0k
	EUwMvIppqzqrBwJ/qfcUS48cOD8wO2GUt7Zda2a8J+ZvaAjo1C5fKEphJcg2UQaEiMohqWkUnut
	9XSSGBzaEDq8Dvjn2xFsFWw==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:c862:b807 with SMTP id 5b1f17b1804b1-4bdcf8ba12emr197997175e9.8.1798224382936;
        Fri, 25 Dec 2026 10:46:22 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm19139192f8f.22.2026.12.25.10.46.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:46:22 -0800 (PST)
Date: Fri, 25 Dec 2026 19:46:21 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: dm-devel@lists.linux.dev
Subject: [RFC PATCH blktests 2/4] dm/004: test SEEK_DATA and SEEK_HOLE on
 device-mapper devices
Message-ID: <0482a12db29c7f70b6532d3b5e83367289573dbc.1798222590.git.lars.ellenberg@linbit.com>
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

Linear targets over sparse loop devices, with an error target in
between, check the target walk of the dm core: a hole across a target
boundary, SEEK_HOLE past a target without holes, buffered writes,
discard, a stacked dm device, a table reload, a linear target over a
device without hole support (null_blk), zero targets as holes, and a
table without a hole-aware target, which does not support the query.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 tests/dm/004     | 128 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/dm/004.out |  59 ++++++++++++++++++++++
 2 files changed, 187 insertions(+)
 create mode 100755 tests/dm/004
 create mode 100644 tests/dm/004.out

diff --git a/tests/dm/004 b/tests/dm/004
new file mode 100755
index 0000000..27c5880
--- /dev/null
+++ b/tests/dm/004
@@ -0,0 +1,128 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Lars Ellenberg
+#
+# Test lseek(SEEK_DATA) and lseek(SEEK_HOLE) on device-mapper devices. A table
+# of linear targets over sparse loop devices, with an error target in between,
+# reports the holes of the loop devices. A hole continues across a target
+# boundary, a target without hole support is data, and SEEK_HOLE continues
+# into the next target when a target has no hole. The answer follows buffered
+# writes, discards, a stacked dm device and a table reload. A linear target
+# over a device without hole support is data. A zero target is a hole. A
+# table in which no target reports holes does not support the query.
+
+. tests/dm/rc
+. common/null_blk
+
+DESCRIPTION="check SEEK_DATA and SEEK_HOLE on device-mapper devices"
+QUICK=1
+
+requires() {
+	_have_program xfs_io
+	_have_null_blk
+	_have_driver loop
+	_have_driver dm-zero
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
+	local img_a img_b loop_a loop_b dev=/dev/mapper/blktests-seek
+	local top=/dev/mapper/blktests-seek-top MiB=$((1 << 20))
+
+	echo "Running ${TEST_NAME}"
+
+	if ! _init_null_blk nr_devices=1 gb=1; then
+		return 1
+	fi
+
+	mkdir "$TMPDIR/tmpfs"
+	mount --types tmpfs testfs "$TMPDIR/tmpfs"
+	img_a="$TMPDIR/tmpfs/a"
+	img_b="$TMPDIR/tmpfs/b"
+	truncate -s 16M "$img_a" "$img_b"
+	xfs_io -c "pwrite -q 0 1M" -c "pwrite -q 4M 1M" "$img_a"
+	xfs_io -c "pwrite -q 6M 1M" "$img_b"
+	loop_a="$(losetup -f --show "$img_a")"
+	loop_b="$(losetup -f --show "$img_b")"
+
+	# 0-8M: a[0-8M], 8-16M: b[4-12M], 16-17M: error, 17-21M: a[8-12M]
+	dmsetup create blktests-seek <<-EOT
+		0 16384 linear $loop_a 0
+		16384 16384 linear $loop_b 8192
+		32768 2048 error
+		34816 8192 linear $loop_a 16384
+	EOT
+	udevadm settle
+
+	if xfs_io -r -c "seek -d 0" "$dev" 2>&1 | grep -Eq "Invalid argument|Operation not supported"; then
+		SKIP_REASONS+=("kernel does not support SEEK_DATA on dm devices")
+	else
+		echo "linear targets over loop devices"
+		seek_map "$dev"
+		seek_one "$dev" -d $((5 * MiB + 1))
+		seek_one "$dev" -h $((16 * MiB + 512))
+
+		echo "buffered write at 12M, not written back"
+		xfs_io -c "pwrite -q $((12 * MiB)) 4k" "$dev"
+		seek_map "$dev"
+		sync "$dev"
+
+		echo "discard at 12M"
+		blkdiscard -o $((12 * MiB)) -l "$MiB" "$dev"
+		seek_map "$dev"
+
+		echo "linear over the dm device, offset 4M, length 16M"
+		dmsetup create blktests-seek-top \
+			--table "0 32768 linear $dev 8192"
+		udevadm settle
+		seek_map "$top"
+		dmsetup remove blktests-seek-top
+
+		echo "table reload, 8-16M: b[0-8M]"
+		dmsetup reload blktests-seek <<-EOT
+			0 16384 linear $loop_a 0
+			16384 16384 linear $loop_b 0
+			32768 2048 error
+			34816 8192 linear $loop_a 16384
+		EOT
+		dmsetup resume blktests-seek
+		seek_map "$dev"
+
+		echo "linear over null_blk without hole support"
+		dmsetup reload blktests-seek <<-EOT
+			0 2048 linear $loop_a 2048
+			2048 2048 linear /dev/nullb0 0
+		EOT
+		dmsetup resume blktests-seek
+		seek_map "$dev"
+
+		echo "zero targets, 0-1M: a[3-4M], 2-3M: a[4-5M]"
+		dmsetup reload blktests-seek <<-EOT
+			0 2048 linear $loop_a 6144
+			2048 2048 zero
+			4096 2048 linear $loop_a 8192
+			6144 2048 zero
+		EOT
+		dmsetup resume blktests-seek
+		seek_map "$dev"
+
+		echo "table without a hole-aware target"
+		dmsetup reload blktests-seek --table "0 2048 error"
+		dmsetup resume blktests-seek
+		udevadm settle
+		xfs_io -r -c "seek -d 0" "$dev" 2>&1 | sed 1d
+	fi
+
+	dmsetup remove blktests-seek
+	losetup -d "$loop_a" "$loop_b"
+	umount --lazy "$TMPDIR/tmpfs"
+	_exit_null_blk
+	echo "Test complete"
+}
diff --git a/tests/dm/004.out b/tests/dm/004.out
new file mode 100644
index 0000000..8814828
--- /dev/null
+++ b/tests/dm/004.out
@@ -0,0 +1,59 @@
+Running dm/004
+linear targets over loop devices
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	10485760
+HOLE	11534336
+DATA	16777216
+HOLE	17825792
+DATA	10485760
+HOLE	17825792
+buffered write at 12M, not written back
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	10485760
+HOLE	11534336
+DATA	12582912
+HOLE	12587008
+DATA	16777216
+HOLE	17825792
+discard at 12M
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	10485760
+HOLE	11534336
+DATA	16777216
+HOLE	17825792
+linear over the dm device, offset 4M, length 16M
+DATA	0
+HOLE	1048576
+DATA	6291456
+HOLE	7340032
+DATA	12582912
+HOLE	13631488
+table reload, 8-16M: b[0-8M]
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	14680064
+HOLE	15728640
+DATA	16777216
+HOLE	17825792
+linear over null_blk without hole support
+HOLE	0
+DATA	1048576
+HOLE	2097152
+zero targets, 0-1M: a[3-4M], 2-3M: a[4-5M]
+HOLE	0
+DATA	2097152
+HOLE	3145728
+table without a hole-aware target
+ERR	0	Operation not supported
+Test complete
-- 
2.53.0

